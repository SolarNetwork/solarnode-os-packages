NAME = sn-pvlib
DIST = 
VERSION = 1.4.0-1$(if $(DIST),+$(DIST),)
PATHS = lib usr var

deb : prep
	fpm -s dir -t deb \
		-n $(NAME) \
		-v $(VERSION) \
		-a all \
		-m 'packaging@solarnetwork.org.nz' \
		--vendor 'SolarNetwork Foundation' \
		--description 'SolarNode pvlib support' \
		--license 'Apache License 2.0' \
		-f \
		-d 'python3 (>= 3.10)' \
		-d 'python3-pip' \
		-d 'python3-venv' \
		-d 'libatlas3-base' \
		-d 'libgfortran5' \
		-d 'libaec0' \
		-d 'libhdf5-103' \
		-d 'libsz2' \
		--after-install $(NAME).postinst \
		--before-remove $(NAME).prerm \
		--after-remove $(NAME).postrm \
		$(PATHS)

prep : 
	find $(PATHS) -type f -name .DS_Store -delete

clean : 
	rm $(NAME)_$(VERSION)_all.deb
