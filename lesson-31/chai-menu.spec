# chai-menu.spec : the tiny demo package of lesson 31, "Repositories: add, trust and build your own".
# It installs one harmless script, chai-menu, that prints a small menu. Use it on a practice server.
# Tools:        sudo dnf install rpm-build
# Version 1.0:  rpmbuild -bb chai-menu.spec
# Version 1.1:  rpmbuild -bb --define "v 1.1" chai-menu.spec
# The package is then in ~/rpmbuild/RPMS/noarch/
Name:      chai-menu
Version:   %{?v}%{!?v:1.0}
Release:   1
Summary:   Prints the menu of the CloudChai shop
License:   MIT
BuildArch: noarch
%description
A tiny demo package for lesson 31.
%install
mkdir -p %{buildroot}/usr/bin
printf '#!/bin/bash\necho "Chai: 3"\necho "Coffee: 4"\n' > %{buildroot}/usr/bin/chai-menu
%files
%attr(755,root,root) /usr/bin/chai-menu
