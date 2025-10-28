PROG = main.exe
CC = g++
CFLAGS = -g -Wall -Werror
CFLAGS2 = -O3 -Wall -Werror
OBJ_DIR = obj

# You can list additional object file names here (e.g., helper.o utils.o)
OBJ_CODE =

# DEPS list any common header files here (e.g., common.h)
DEPS =
# The final list of object files, correctly prefixed with the object directory.
OBJ = $(addprefix $(OBJ_DIR)/, $(OBJ_CODE)) $(OBJ_DIR)/main.o

# Linking the final program
$(PROG): $(OBJ)
	$(CC) -o $@ $^ $(CFLAGS)



# --- Targets ---

# Target to create the object directory if it doesn't exist.
# The '| $(OBJ_DIR)' syntax in the pattern rule (below) ensures this is run first.
$(OBJ_DIR):
	@mkdir -p $(OBJ_DIR)

# Pattern rule: Compile a source file (%.c) into an object file ($(OBJ_DIR)/%.o).
# The prerequisite '| $(OBJ_DIR)' ensures the directory is created first.
$(OBJ_DIR)/%.o: %.cpp $(DEPS) | $(OBJ_DIR)
	$(CC) -c -o $@ $< $(CFLAGS)


# Standard cleanup target
.PHONY: clean
clean:
	rm -rf $(OBJ_DIR) $(PROG)

.PHONY: all
all: $(PROG)
