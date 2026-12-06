{ lib, hasTag }:
[
  (lib.mkIf (hasTag "speqtral") {
    name = "SpeQtral";
    bookmarks = [
      {
        name = "My Agile (All Projects)";
        url = "http://10.1.5.5:3000/agile/board?set_filter=1&f%5B%5D=assigned_to_id&op%5Bassigned_to_id%5D=%3D&v%5Bassigned_to_id%5D%5B%5D=me&f_status%5B%5D=1&f_status%5B%5D=7&f_status%5B%5D=2&f_status%5B%5D=4&f_status%5B%5D=18&f_status%5B%5D=8&f_status%5B%5D=11&f_status%5B%5D=10&c%5B%5D=project&c%5B%5D=tracker&c%5B%5D=done_ratio&c%5B%5D=parent";
      }
      {
        name = "pve-qnex-apps";
        url = "pve-qnex-apps.speqtranet.com:8006";
      }
      {
        name = "pve-infra";
        url = "https://10.1.0.47:8006";
      }
      {
        name = "GitHub Actions Runners";
        url = "https://github.com/organizations/SpeQtral/settings/actions/runners";
      }
      {
        name = "SpeQtral Computers";
        url = "https://speqtralquantum.sharepoint.com/:l:/r/sites/management/Lists/SpeQtral%20Computers?e=GCmsHn";
      }
    ];
  })
  {
    name = "Cycling";
    bookmarks = [
      {
        name = "Pedalah";
        url = "https://pedalah.com/";
      }
      {
        name = "FIT File Editor";
        url = "https://fitfileeditor.com/";
      }
    ];
  }
  {
    name = "Nix";
    bookmarks = [
      {
        name = "home-manager options";
        url = "https://nix-community.github.io/home-manager/options.xhtml";
      }
      {
        name = "Nix Packages";
        url = "https://search.nixos.org/packages?channel=unstable&";
      }
      {
        name = "Nix Options";
        url = "https://search.nixos.org/options?channel=unstable&";
      }
    ];
  }
  {
    name = "C++";
    bookmarks = [
      {
        name = "cppreference";
        url = "https://en.cppreference.com/w/";
      }
      {
        name = "C++ Standard Draft";
        url = "https://eel.is/c++draft/";
      }
      {
        name = "vcpkg packages";
        url = "https://vcpkg.io/en/packages";
      }
      {
        name = "cpp-grail";
        url = "https://bashar-ahmed.github.io/cpp-grail/";
      }
    ];
  }
  {
    name = "Self-Hosted";
    bookmarks = [
      {
        name = "Audiobookshelf";
        url = "https://audiobookshelf.corgi-dojo.ts.net";
      }
      {
        name = "Floppy";
        url = "https://floppy.corgi-dojo.ts.net";
      }
      {
        name = "Immich";
        url = "https://immich.corgi-dojo.ts.net";
      }
      {
        name = "Jellyfin";
        url = "https://jellyfin.corgi-dojo.ts.net";
      }
      {
        name = "Nextcloud";
        url = "https://nextcloud.corgi-dojo.ts.net";
      }
      {
        name = "Komga";
        url = "https://komga.corgi-dojo.ts.net";
      }
      {
        name = "Pinchflat";
        url = "https://pinchflat.corgi-dojo.ts.net";
      }
      {
        name = "Dreeve";
        url = "https://dreeve.corgi-dojo.ts.net";
      }
      {
        name = "Mealie";
        url = "https://mealie.corgi-dojo.ts.net";
      }
      {
        name = "Wanderer";
        url = "https://wanderer.corgi-dojo.ts.net";
      }
      {
        name = "Forgejo";
        url = "https://forgejo.corgi-dojo.ts.net";
      }
      {
        name = "Paperless";
        url = "https://paperless.corgi-dojo.ts.net";
      }
      {
        name = "Homepage";
        url = "https://homepage.corgi-dojo.ts.net";
      }
    ];
  }
]
