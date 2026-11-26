{
  modules.admin.user = {
    extraGroups = ["wheel"];
  };

  modules.serial.user = {
    extraGroups = ["dialout"];
  };
}
