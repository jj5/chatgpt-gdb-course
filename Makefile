LESSONS := $(sort $(wildcard lesson[0-9][0-9]-*))

.PHONY: all debug optimized clean test list capstone

all debug optimized clean:
	@set -e; for d in $(LESSONS); do \
	  if [ -f "$$d/Makefile" ]; then \
	    echo "==> $$d: $@"; \
	    $(MAKE) -s -C "$$d" $@; \
	  fi; \
	done

capstone:
	$(MAKE) -C capstone

test: all
	@./scripts/smoke-test.sh

list:
	@printf '%s\n' $(LESSONS)
