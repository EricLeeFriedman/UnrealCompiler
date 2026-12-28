int items[3];
int moved() {
    try {
        throw items;
    } catch (int a[]) {
        ++a;
        int** place = &a;
        return **place;
    } catch (const char name[4]) {
        name = nullptr;
    } catch (int* const fixed) {
        ++fixed;  // error
    }
    return 0;
}
struct Block { int row[3]; };
const int (Block::*row)[3] = &Block::row;
int (Block::*shorter)[2] = &Block::row;  // error
int (Block::*plain)[3] = row;  // error
