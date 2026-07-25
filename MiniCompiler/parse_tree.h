#ifndef PARSE_TREE_H
#define PARSE_TREE_H


typedef struct Node
{
    char name[50];

    struct Node *child[10];

    int childCount;

}Node;



Node* createNode(char *name);


void addChild(Node *parent, Node *child);


void generateDot(Node *root, FILE *fp);



#endif