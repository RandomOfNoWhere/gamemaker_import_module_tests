{
  "resourceType": "GMRoom",
  "name": "rm_main",
  "roomSettings": {
    "Width": 320,
    "Height": 180
  },
  "layers": [
    {
      "resourceType": "GMRInstanceLayer",
      "name": "Instances",
      "instances": [
        {
          "name": "inst_player",
          "x": 40,
          "y": 60,
          "scaleX": 2,
          "scaleY": 2,
          "rotation": 90,
          "objectId": {
            "name": "obj_player",
            "path": "objects/obj_player/obj_player.yy"
          }
        }
      ]
    },
    {
      "resourceType": "GMRAssetLayer",
      "name": "Assets",
      "assets": [
        {
          "name": "graphic_1",
          "x": 100,
          "y": 20,
          "scaleX": 1,
          "scaleY": 1,
          "rotation": 0,
          "spriteId": {
            "name": "spr_player",
            "path": "sprites/spr_player/spr_player.yy"
          }
        }
      ]
    },
    {
      "resourceType": "GMRTileLayer",
      "name": "Tiles",
      "tiles": {
        "TileCompressedData": [
          1
        ]
      }
    }
  ]
}
