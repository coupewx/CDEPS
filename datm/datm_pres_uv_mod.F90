module datm_pres_uv_mod

  use ESMF             , only : ESMF_SUCCESS, ESMF_State
  use shr_kind_mod     , only : r8=>shr_kind_r8
  use dshr_methods_mod , only : dshr_state_getfldptr, chkerr
  use dshr_strdata_mod , only : shr_strdata_type, shr_strdata_get_stream_pointer
  use dshr_fldlist_mod , only : fldlist_type, dshr_fldlist_add

  implicit none
  private

  public :: datm_pres_uv_advertise
  public :: datm_pres_uv_init_pointers
  public :: datm_pres_uv_advance

  real(r8), pointer :: Sa_ephyto1UVA(:) => null()
  real(r8), pointer :: Sa_ephyto1UVB(:) => null()
  real(r8), pointer :: Sa_ephyto1UVC(:) => null()
  real(r8), pointer :: Sa_ephyto5UVA(:) => null()
  real(r8), pointer :: Sa_ephyto5UVB(:) => null()
  real(r8), pointer :: Sa_ephyto5UVC(:) => null()
  real(r8), pointer :: Sa_ephyto7UVA(:) => null()
  real(r8), pointer :: Sa_ephyto7UVB(:) => null()
  real(r8), pointer :: Sa_ephyto7UVC(:) => null()

  real(r8), pointer :: strm_Sa_ephyto1UVA(:) => null()
  real(r8), pointer :: strm_Sa_ephyto1UVB(:) => null()
  real(r8), pointer :: strm_Sa_ephyto1UVC(:) => null()
  real(r8), pointer :: strm_Sa_ephyto5UVA(:) => null()
  real(r8), pointer :: strm_Sa_ephyto5UVB(:) => null()
  real(r8), pointer :: strm_Sa_ephyto5UVC(:) => null()
  real(r8), pointer :: strm_Sa_ephyto7UVA(:) => null()
  real(r8), pointer :: strm_Sa_ephyto7UVB(:) => null()
  real(r8), pointer :: strm_Sa_ephyto7UVC(:) => null()

  character(len=*), parameter :: u_FILE_u = __FILE__

contains

  subroutine datm_pres_uv_advertise(fldsExport)
    type(fldlist_type), pointer :: fldsExport

    call dshr_fldList_add(fldsExport, 'Sa_ephyto1UVA')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto1UVB')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto1UVC')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto5UVA')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto5UVB')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto5UVC')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto7UVA')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto7UVB')
    call dshr_fldList_add(fldsExport, 'Sa_ephyto7UVC')

  end subroutine datm_pres_uv_advertise

  subroutine datm_pres_uv_init_pointers(exportState, sdat, rc)
    type(ESMF_State), intent(inout) :: exportState
    type(shr_strdata_type), intent(in) :: sdat
    integer, intent(out) :: rc
    character(len=*), parameter :: subname = "(datm_pres_uv_init_pointers): "

    rc = ESMF_SUCCESS

    call dshr_state_getfldptr(exportState, 'Sa_ephyto1UVA', fldptr1=Sa_ephyto1UVA, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto1UVA', strm_Sa_ephyto1UVA, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto1UVA stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto1UVB', fldptr1=Sa_ephyto1UVB, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto1UVB', strm_Sa_ephyto1UVB, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto1UVB stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto1UVC', fldptr1=Sa_ephyto1UVC, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto1UVC', strm_Sa_ephyto1UVC, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto1UVC stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto5UVA', fldptr1=Sa_ephyto5UVA, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto5UVA', strm_Sa_ephyto5UVA, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto5UVA stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto5UVB', fldptr1=Sa_ephyto5UVB, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto5UVB', strm_Sa_ephyto5UVB, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto5UVB stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto5UVC', fldptr1=Sa_ephyto5UVC, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto5UVC', strm_Sa_ephyto5UVC, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto5UVC stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto7UVA', fldptr1=Sa_ephyto7UVA, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto7UVA', strm_Sa_ephyto7UVA, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto7UVA stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto7UVB', fldptr1=Sa_ephyto7UVB, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto7UVB', strm_Sa_ephyto7UVB, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto7UVB stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call dshr_state_getfldptr(exportState, 'Sa_ephyto7UVC', fldptr1=Sa_ephyto7UVC, rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return
    call shr_strdata_get_stream_pointer(sdat, 'Sa_ephyto7UVC', strm_Sa_ephyto7UVC, requirePointer=.true., &
         errmsg=subname//'ERROR: Sa_ephyto7UVC stream must be associated', rc=rc)
    if (ChkErr(rc,__LINE__,u_FILE_u)) return

  end subroutine datm_pres_uv_init_pointers

  subroutine datm_pres_uv_advance()

    Sa_ephyto1UVA(:) = strm_Sa_ephyto1UVA(:)
    Sa_ephyto1UVB(:) = strm_Sa_ephyto1UVB(:)
    Sa_ephyto1UVC(:) = strm_Sa_ephyto1UVC(:)
    Sa_ephyto5UVA(:) = strm_Sa_ephyto5UVA(:)
    Sa_ephyto5UVB(:) = strm_Sa_ephyto5UVB(:)
    Sa_ephyto5UVC(:) = strm_Sa_ephyto5UVC(:)
    Sa_ephyto7UVA(:) = strm_Sa_ephyto7UVA(:)
    Sa_ephyto7UVB(:) = strm_Sa_ephyto7UVB(:)
    Sa_ephyto7UVC(:) = strm_Sa_ephyto7UVC(:)

  end subroutine datm_pres_uv_advance

end module datm_pres_uv_mod
