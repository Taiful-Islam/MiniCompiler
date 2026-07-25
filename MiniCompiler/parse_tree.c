#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "parse_tree.h"


int nodeCount = 0;



Node* createNode(char *name)
{
    Node *node = (Node*)malloc(sizeof(Node));


    strcpy(node->name,name);


    node->childCount = 0;


    return node;
}



void addChild(Node *parent, Node *child)
{

    parent->child[parent->childCount++] = child;

}



void generateDot(Node *root, FILE *fp)
{

    if(root == NULL)
        return;


    int current = nodeCount++;


    fprintf(fp,
    "node%d[label=\"%s\"];\n",
    current,
    root->name);



    for(int i=0;i<root->childCount;i++)
    {

        int childID = nodeCount;


        generateDot(root->child[i],fp);


        fprintf(fp,
        "node%d -> node%d;\n",
        current,
        childID);

    }

}
