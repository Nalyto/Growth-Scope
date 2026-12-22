-- Nalyto: safe workspace deletion
-- Run this once in Supabase SQL Editor.
-- Owners may delete only workspaces they own. Related content/plans/members
-- are removed automatically by the FK cascade when workspace is deleted.

ALTER TABLE public.workspaces
  DROP CONSTRAINT IF EXISTS workspaces_owner_id_fkey;
ALTER TABLE public.workspaces
  ADD CONSTRAINT workspaces_owner_id_fkey
  FOREIGN KEY (owner_id) REFERENCES auth.users(id) ON DELETE CASCADE;

ALTER TABLE public.contents
  DROP CONSTRAINT IF EXISTS contents_workspace_id_fkey;
ALTER TABLE public.contents
  ADD CONSTRAINT contents_workspace_id_fkey
  FOREIGN KEY (workspace_id) REFERENCES public.workspaces(id) ON DELETE CASCADE;

ALTER TABLE public.content_plans
  DROP CONSTRAINT IF EXISTS content_plans_workspace_id_fkey;
ALTER TABLE public.content_plans
  ADD CONSTRAINT content_plans_workspace_id_fkey
  FOREIGN KEY (workspace_id) REFERENCES public.workspaces(id) ON DELETE CASCADE;

ALTER TABLE public.workspace_members
  DROP CONSTRAINT IF EXISTS workspace_members_workspace_id_fkey;
ALTER TABLE public.workspace_members
  ADD CONSTRAINT workspace_members_workspace_id_fkey
  FOREIGN KEY (workspace_id) REFERENCES public.workspaces(id) ON DELETE CASCADE;

GRANT DELETE ON TABLE public.workspaces TO authenticated;

DROP POLICY IF EXISTS "Owners can delete their workspaces" ON public.workspaces;
CREATE POLICY "Owners can delete their workspaces"
ON public.workspaces
FOR DELETE
TO authenticated
USING (owner_id = auth.uid());
