#if COLORED_LIGHTING < 512
    const ivec3 sceneVoxelVolumeSize = ivec3(COLORED_LIGHTING_INTERNAL, 64, COLORED_LIGHTING_INTERNAL);
#else
    const ivec3 sceneVoxelVolumeSize = ivec3(512, 64, 512);
#endif

vec3 playerToSceneVoxel(vec3 playerPos) {
    return playerPos + cameraPositionBestFract + 0.5 * vec3(sceneVoxelVolumeSize);
}

vec3 playerToPreviousSceneVoxel(vec3 previousPlayerPos) {
    return previousPlayerPos + previousCameraPositionBestFract + 0.5 * vec3(sceneVoxelVolumeSize);
}

#include "/lib/voxelization/reflectionVoxelData.glsl"

bool CheckInsideSceneVoxelVolume(vec3 voxelPos) {
    #ifndef SHADOW
        voxelPos -= 0.5 * sceneVoxelVolumeSize;
        voxelPos += sign(voxelPos) * 0.95;
        voxelPos += 0.5 * sceneVoxelVolumeSize;
    #endif
    voxelPos /= vec3(sceneVoxelVolumeSize);
    return clamp01(voxelPos) == voxelPos;
}

#if defined SHADOW && defined VERTEX_SHADER
    void UpdateSceneVoxelMap(int mat, vec3 normal, vec3 position) {
        ivec3 eligibleStages = ivec3(
            MC_RENDER_STAGE_TERRAIN_SOLID,
            MC_RENDER_STAGE_TERRAIN_CUTOUT,
            MC_RENDER_STAGE_TERRAIN_CUTOUT_MIPPED
        );

        if (!any(equal(ivec3(renderStage), eligibleStages))) return;

        vec3 viewPos  = mat3(gl_ModelViewMatrix) * (gl_Vertex.xyz + at_midBlock.xyz / 64.0) + gl_ModelViewMatrix[3].xyz;
        vec3 scenePos = mat3(shadowModelViewInverse) * viewPos + shadowModelViewInverse[3].xyz;
        vec3 voxelPos = playerToSceneVoxel(scenePos);

        if (CheckInsideSceneVoxelVolume(voxelPos)) {
            bool doSolidBlockCheck = true;
            bool storeToAllFaces = false;
            bool storeToAllFacesExceptTop = false;
            uint matM = mat > 10 ? uint(mat) : 1u;
            vec2 textureRad = abs(texCoord - mc_midTexCoord.xy);
            vec2 origin = mc_midTexCoord.xy - textureRad;
            if (mat < 12516) {
                if (mat < 12401) {
                    if (mat < 12361) {
                        if (mat < 12341) {
                            if (mat < 12336) {
                                if (mat < 12334) {
                                    if (mat < 12333) {
                                        if (mat == 12332) {
                                            return;
                                        }
                                    } else { // mat >= 12333
                                        if (mat == 12333) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12334
                                    if (mat < 12335) {
                                        if (mat == 12334) {
                                            return;
                                        }
                                    } else { // mat >= 12335
                                        if (mat == 12335) {
                                            return;
                                        }
                                    }
                                }
                            } else { // mat >= 12336
                                if (mat < 12338) {
                                    if (mat < 12337) {
                                        if (mat == 12336) {
                                            return;
                                        }
                                    } else { // mat >= 12337
                                        if (mat == 12337) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12338
                                    if (mat < 12339) {
                                        if (mat == 12338) {
                                            return;
                                        }
                                    } else { // mat >= 12339
                                        if (mat < 12340) {
                                            if (mat == 12339) {
                                                return;
                                            }
                                        } else { // mat >= 12340
                                            if (mat == 12340) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12341
                            if (mat < 12349) {
                                if (mat < 12346) {
                                    if (mat < 12345) {
                                        if (mat == 12344) {
                                            return;
                                        }
                                    } else { // mat >= 12345
                                        if (mat == 12345) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12346
                                    if (mat < 12347) {
                                        if (mat == 12346) {
                                            return;
                                        }
                                    } else { // mat >= 12347
                                        if (mat < 12348) {
                                            if (mat == 12347) {
                                                return;
                                            }
                                        } else { // mat >= 12348
                                            if (mat == 12348) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12349
                                if (mat < 12358) {
                                    if (mat < 12357) {
                                        if (mat == 12356) {
                                            if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            } else return;
                                        }
                                    } else { // mat >= 12357
                                        if (mat == 12357) {
                                            if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            } else return;
                                        }
                                    }
                                } else { // mat >= 12358
                                    if (mat < 12359) {
                                        if (mat == 12358) {
                                            if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            } else return;
                                        }
                                    } else { // mat >= 12359
                                        if (mat < 12360) {
                                            if (mat == 12359) {
                                                if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                    doSolidBlockCheck = false;
                                                    storeToAllFaces = true;
                                                } else return;
                                            }
                                        } else { // mat >= 12360
                                            if (mat == 12360) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else { // mat >= 12361
                        if (mat < 12378) {
                            if (mat < 12373) {
                                if (mat < 12363) {
                                    if (mat < 12362) {
                                        if (mat == 12361) {
                                            return;
                                        }
                                    } else { // mat >= 12362
                                        if (mat == 12362) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12363
                                    if (mat < 12364) {
                                        if (mat == 12363) {
                                            return;
                                        }
                                    } else { // mat >= 12364
                                        if (mat < 12369) {
                                            if (mat == 12368) {
                                                return;
                                            }
                                        } else { // mat >= 12369
                                            if (mat == 12372) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12373
                                if (mat < 12375) {
                                    if (mat < 12374) {
                                        if (mat == 12373) {
                                            return;
                                        }
                                    } else { // mat >= 12374
                                        if (mat == 12374) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12375
                                    if (mat < 12376) {
                                        if (mat == 12375) {
                                            return;
                                        }
                                    } else { // mat >= 12376
                                        if (mat < 12377) {
                                            if (mat == 12376) {
                                                return;
                                            }
                                        } else { // mat >= 12377
                                            if (mat == 12377) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12378
                            if (mat < 12389) {
                                if (mat < 12380) {
                                    if (mat < 12379) {
                                        if (mat == 12378) {
                                            return;
                                        }
                                    } else { // mat >= 12379
                                        if (mat == 12379) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12380
                                    if (mat < 12385) {
                                        if (mat == 12384) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12385
                                        if (mat < 12386) {
                                            if (mat == 12385) {
                                                doSolidBlockCheck = false;
                                            }
                                        } else { // mat >= 12386
                                            if (mat == 12388) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12389
                                if (mat < 12394) {
                                    if (mat < 12393) {
                                        if (mat == 12392) {
                                            return;
                                        }
                                    } else { // mat >= 12393
                                        if (mat == 12393) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12394
                                    if (mat < 12395) {
                                        if (mat == 12394) {
                                            return;
                                        }
                                    } else { // mat >= 12395
                                        if (mat < 12396) {
                                            if (mat == 12395) {
                                                return;
                                            }
                                        } else { // mat >= 12396
                                            if (mat == 12400) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else { // mat >= 12401
                    if (mat < 12468) {
                        if (mat < 12434) {
                            if (mat < 12406) {
                                if (mat < 12403) {
                                    if (mat < 12402) {
                                        if (mat == 12401) {
                                            return;
                                        }
                                    } else { // mat >= 12402
                                        if (mat == 12402) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12403
                                    if (mat < 12404) {
                                        if (mat == 12403) {
                                            return;
                                        }
                                    } else { // mat >= 12404
                                        if (mat < 12405) {
                                            if (mat == 12404) {
                                                return;
                                            }
                                        } else { // mat >= 12405
                                            if (mat == 12405) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12406
                                if (mat < 12408) {
                                    if (mat < 12407) {
                                        if (mat == 12406) {
                                            return;
                                        }
                                    } else { // mat >= 12407
                                        if (mat == 12407) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12408
                                    if (mat < 12429) {
                                        if (mat == 12428) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12429
                                        if (mat < 12433) {
                                            if (mat == 12432) {
                                                return;
                                            }
                                        } else { // mat >= 12433
                                            if (mat == 12433) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12434
                            if (mat < 12451) {
                                if (mat < 12436) {
                                    if (mat < 12435) {
                                        if (mat == 12434) {
                                            return;
                                        }
                                    } else { // mat >= 12435
                                        if (mat == 12435) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12436
                                    if (mat < 12449) {
                                        if (mat == 12448) {
                                            return;
                                        }
                                    } else { // mat >= 12449
                                        if (mat < 12450) {
                                            if (mat == 12449) {
                                                return;
                                            }
                                        } else { // mat >= 12450
                                            if (mat == 12450) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12451
                                if (mat < 12465) {
                                    if (mat < 12452) {
                                        if (mat == 12451) {
                                            return;
                                        }
                                    } else { // mat >= 12452
                                        if (mat == 12464) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12465
                                    if (mat < 12466) {
                                        if (mat == 12465) {
                                            return;
                                        }
                                    } else { // mat >= 12466
                                        if (mat < 12467) {
                                            if (mat == 12466) {
                                                return;
                                            }
                                        } else { // mat >= 12467
                                            if (mat == 12467) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else { // mat >= 12468
                        if (mat < 12497) {
                            if (mat < 12477) {
                                if (mat < 12474) {
                                    if (mat < 12473) {
                                        if (mat == 12472) {
                                            return;
                                        }
                                    } else { // mat >= 12473
                                        if (mat == 12473) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12474
                                    if (mat < 12475) {
                                        if (mat == 12474) {
                                            return;
                                        }
                                    } else { // mat >= 12475
                                        if (mat < 12476) {
                                            if (mat == 12475) {
                                                return;
                                            }
                                        } else { // mat >= 12476
                                            if (mat == 12476) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12477
                                if (mat < 12482) {
                                    if (mat < 12481) {
                                        if (mat == 12480) {
                                            return;
                                        }
                                    } else { // mat >= 12481
                                        if (mat == 12481) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12482
                                    if (mat < 12483) {
                                        if (mat == 12482) {
                                            return;
                                        }
                                    } else { // mat >= 12483
                                        if (mat < 12484) {
                                            if (mat == 12483) {
                                                return;
                                            }
                                        } else { // mat >= 12484
                                            if (mat == 12496) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12497
                            if (mat < 12511) {
                                if (mat < 12501) {
                                    if (mat < 12498) {
                                        if (mat == 12497) {
                                            doSolidBlockCheck = false;
                                        }
                                    } else { // mat >= 12498
                                        if (mat == 12500) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    }
                                } else { // mat >= 12501
                                    if (mat < 12509) {
                                        if (mat == 12508) {
                                            return;
                                        }
                                    } else { // mat >= 12509
                                        if (mat < 12510) {
                                            if (mat == 12509) {
                                                return;
                                            }
                                        } else { // mat >= 12510
                                            if (mat == 12510) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12511
                                if (mat < 12513) {
                                    if (mat < 12512) {
                                        if (mat == 12511) {
                                            return;
                                        }
                                    } else { // mat >= 12512
                                        if (mat == 12512) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12513
                                    if (mat < 12514) {
                                        if (mat == 12513) {
                                            return;
                                        }
                                    } else { // mat >= 12514
                                        if (mat < 12515) {
                                            if (mat == 12514) {
                                                return;
                                            }
                                        } else { // mat >= 12515
                                            if (mat == 12515) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            } else { // mat >= 12516
                if (mat < 12653) {
                    if (mat < 12577) {
                        if (mat < 12543) {
                            if (mat < 12527) {
                                if (mat < 12525) {
                                    if (mat < 12517) {
                                        if (mat == 12516) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12517
                                        if (mat == 12524) {
                                            doSolidBlockCheck = false;
                                        }
                                    }
                                } else { // mat >= 12525
                                    if (mat < 12526) {
                                        if (mat == 12525) {
                                            doSolidBlockCheck = false;
                                        }
                                    } else { // mat >= 12526
                                        if (mat == 12526) {
                                            doSolidBlockCheck = false;
                                        }
                                    }
                                }
                            } else { // mat >= 12527
                                if (mat < 12529) {
                                    if (mat < 12528) {
                                        if (mat == 12527) {
                                            doSolidBlockCheck = false;
                                        }
                                    } else { // mat >= 12528
                                        if (mat == 12528) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    }
                                } else { // mat >= 12529
                                    if (mat < 12541) {
                                        if (mat == 12540) {
                                            return;
                                        }
                                    } else { // mat >= 12541
                                        if (mat < 12542) {
                                            if (mat == 12541) {
                                                return;
                                            }
                                        } else { // mat >= 12542
                                            if (mat == 12542) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12543
                            if (mat < 12548) {
                                if (mat < 12545) {
                                    if (mat < 12544) {
                                        if (mat == 12543) {
                                            return;
                                        }
                                    } else { // mat >= 12544
                                        if (mat == 12544) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12545
                                    if (mat < 12546) {
                                        if (mat == 12545) {
                                            return;
                                        }
                                    } else { // mat >= 12546
                                        if (mat < 12547) {
                                            if (mat == 12546) {
                                                return;
                                            }
                                        } else { // mat >= 12547
                                            if (mat == 12547) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12548
                                if (mat < 12574) {
                                    if (mat < 12573) {
                                        if (mat == 12572) {
                                            return;
                                        }
                                    } else { // mat >= 12573
                                        if (mat == 12573) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12574
                                    if (mat < 12575) {
                                        if (mat == 12574) {
                                            return;
                                        }
                                    } else { // mat >= 12575
                                        if (mat < 12576) {
                                            if (mat == 12575) {
                                                return;
                                            }
                                        } else { // mat >= 12576
                                            if (mat == 12576) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else { // mat >= 12577
                        if (mat < 12621) {
                            if (mat < 12582) {
                                if (mat < 12579) {
                                    if (mat < 12578) {
                                        if (mat == 12577) {
                                            return;
                                        }
                                    } else { // mat >= 12578
                                        if (mat == 12578) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12579
                                    if (mat < 12580) {
                                        if (mat == 12579) {
                                            return;
                                        }
                                    } else { // mat >= 12580
                                        if (mat < 12581) {
                                            if (mat == 12580) {
                                                return;
                                            }
                                        } else { // mat >= 12581
                                            if (mat == 12581) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12582
                                if (mat < 12584) {
                                    if (mat < 12583) {
                                        if (mat == 12582) {
                                            return;
                                        }
                                    } else { // mat >= 12583
                                        if (mat == 12583) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12584
                                    if (mat < 12589) {
                                        if (mat == 12588) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12589
                                        if (mat < 12609) {
                                            if (mat == 12608) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        } else { // mat >= 12609
                                            if (mat == 12620) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12621
                            if (mat < 12641) {
                                if (mat < 12623) {
                                    if (mat < 12622) {
                                        if (mat == 12621) {
                                            return;
                                        }
                                    } else { // mat >= 12622
                                        if (mat == 12622) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12623
                                    if (mat < 12624) {
                                        if (mat == 12623) {
                                            return;
                                        }
                                    } else { // mat >= 12624
                                        if (mat < 12625) {
                                            if (mat == 12624) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        } else { // mat >= 12625
                                            if (mat == 12640) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12641
                                if (mat < 12650) {
                                    if (mat < 12649) {
                                        if (mat == 12648) {
                                            return;
                                        }
                                    } else { // mat >= 12649
                                        if (mat == 12649) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12650
                                    if (mat < 12651) {
                                        if (mat == 12650) {
                                            return;
                                        }
                                    } else { // mat >= 12651
                                        if (mat < 12652) {
                                            if (mat == 12651) {
                                                return;
                                            }
                                        } else { // mat >= 12652
                                            if (mat == 12652) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else { // mat >= 12653
                    if (mat < 12702) {
                        if (mat < 12688) {
                            if (mat < 12669) {
                                if (mat < 12655) {
                                    if (mat < 12654) {
                                        if (mat == 12653) {
                                            return;
                                        }
                                    } else { // mat >= 12654
                                        if (mat == 12654) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12655
                                    if (mat < 12656) {
                                        if (mat == 12655) {
                                            return;
                                        }
                                    } else { // mat >= 12656
                                        if (mat < 12661) {
                                            if (mat == 12660) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        } else { // mat >= 12661
                                            if (mat == 12668) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12669
                                if (mat < 12685) {
                                    if (mat < 12677) {
                                        if (mat == 12676) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12677
                                        if (mat == 12684) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12685
                                    if (mat < 12686) {
                                        if (mat == 12685) {
                                            return;
                                        }
                                    } else { // mat >= 12686
                                        if (mat < 12687) {
                                            if (mat == 12686) {
                                                return;
                                            }
                                        } else { // mat >= 12687
                                            if (mat == 12687) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12688
                            if (mat < 12697) {
                                if (mat < 12694) {
                                    if (mat < 12693) {
                                        if (mat == 12692) {
                                            return;
                                        }
                                    } else { // mat >= 12693
                                        if (mat == 12693) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12694
                                    if (mat < 12695) {
                                        if (mat == 12694) {
                                            return;
                                        }
                                    } else { // mat >= 12695
                                        if (mat < 12696) {
                                            if (mat == 12695) {
                                                return;
                                            }
                                        } else { // mat >= 12696
                                            if (mat == 12696) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12697
                                if (mat < 12699) {
                                    if (mat < 12698) {
                                        if (mat == 12697) {
                                            return;
                                        }
                                    } else { // mat >= 12698
                                        if (mat == 12698) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12699
                                    if (mat < 12700) {
                                        if (mat == 12699) {
                                            return;
                                        }
                                    } else { // mat >= 12700
                                        if (mat < 12701) {
                                            if (mat == 12700) {
                                                return;
                                            }
                                        } else { // mat >= 12701
                                            if (mat == 12701) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else { // mat >= 12702
                        if (mat < 12720) {
                            if (mat < 12715) {
                                if (mat < 12704) {
                                    if (mat < 12703) {
                                        if (mat == 12702) {
                                            return;
                                        }
                                    } else { // mat >= 12703
                                        if (mat == 12703) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12704
                                    if (mat < 12713) {
                                        if (mat == 12712) {
                                            if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            } else return;
                                        }
                                    } else { // mat >= 12713
                                        if (mat < 12714) {
                                            if (mat == 12713) {
                                                if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                    doSolidBlockCheck = false;
                                                    storeToAllFaces = true;
                                                } else return;
                                            }
                                        } else { // mat >= 12714
                                            if (mat == 12714) {
                                                if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                    doSolidBlockCheck = false;
                                                    storeToAllFaces = true;
                                                } else return;
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12715
                                if (mat < 12717) {
                                    if (mat < 12716) {
                                        if (mat == 12715) {
                                            if (abs(abs(normal.x) - 0.5) < 0.25) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            } else return;
                                        }
                                    } else { // mat >= 12716
                                        if (mat == 12716) {
                                            doSolidBlockCheck = false;
                                            storeToAllFaces = true;
                                        }
                                    }
                                } else { // mat >= 12717
                                    if (mat < 12718) {
                                        if (mat == 12717) {
                                            doSolidBlockCheck = false;
                                            storeToAllFaces = true;
                                        }
                                    } else { // mat >= 12718
                                        if (mat < 12719) {
                                            if (mat == 12718) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            }
                                        } else { // mat >= 12719
                                            if (mat == 12719) {
                                                doSolidBlockCheck = false;
                                                storeToAllFaces = true;
                                            }
                                        }
                                    }
                                }
                            }
                        } else { // mat >= 12720
                            if (mat < 12745) {
                                if (mat < 12742) {
                                    if (mat < 12741) {
                                        if (mat == 12740) {
                                            return;
                                        }
                                    } else { // mat >= 12741
                                        if (mat == 12741) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12742
                                    if (mat < 12743) {
                                        if (mat == 12742) {
                                            return;
                                        }
                                    } else { // mat >= 12743
                                        if (mat < 12744) {
                                            if (mat == 12743) {
                                                return;
                                            }
                                        } else { // mat >= 12744
                                            if (mat == 12744) {
                                                if (textureRad.y < 5.0 / atlasSize.y) {
                                                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                    if (textureRad.x < 5.0 / atlasSize.x) return;
                                                
                                                    // Half textureRad for stairs and slabs to not overshoot their textures
                                                    textureRad *= 0.5;
                                                
                                                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                                }
                                                
                                                doSolidBlockCheck = false;
                                                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                            }
                                        }
                                    }
                                }
                            } else { // mat >= 12745
                                if (mat < 12761) {
                                    if (mat < 12753) {
                                        if (mat == 12752) {
                                            if (textureRad.y < 5.0 / atlasSize.y) {
                                                // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                                                if (textureRad.x < 5.0 / atlasSize.x) return;
                                            
                                                // Half textureRad for stairs and slabs to not overshoot their textures
                                                textureRad *= 0.5;
                                            
                                                // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                                                // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                                            }
                                            
                                            doSolidBlockCheck = false;
                                            if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
                                        }
                                    } else { // mat >= 12753
                                        if (mat == 12760) {
                                            return;
                                        }
                                    }
                                } else { // mat >= 12761
                                    if (mat < 12762) {
                                        if (mat == 12761) {
                                            return;
                                        }
                                    } else { // mat >= 12762
                                        if (mat < 12763) {
                                            if (mat == 12762) {
                                                return;
                                            }
                                        } else { // mat >= 12763
                                            if (mat == 12763) {
                                                return;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }


            if (mat == 10132) { // Grass Block Regular
                if (texture2D(tex, mc_midTexCoord.xy).a < 0.5) return; // Grass Block Side Overlay
            }

            if (abs(mat - 10009) <= 2) { // Leaves (10007, 10009, 10011)
                doSolidBlockCheck = false;
            }

            if (mat == 10129 // Farmland:Dry
                || mat == 10137 // Farmland:Wet
                || mat == 10493 // Dirt Path
            ) { 
                doSolidBlockCheck = false;
                textureRad *= 0.5;
                origin.y += 2.0 / atlasSize.y;
            } 

            if (mat == 10544 // Glow Lichen
                || abs(mat - 10069) <= 1 // Lava (10068, 10070)
            ) { 
                if (abs(dot(textureRad, vec2(atlasSize.x, -atlasSize.y))) < 4.5)
                    storeToAllFaces = true;
                else return;
            }
            
            // Half blocks that we want to display as full blocks in reflections
            if (mat == 10035 // Stone Bricks, Mossy Stone Bricks
                || abs(mat - 10095) <= 12 && mat % 4 == 3 // Stone, Smooth Stone, Granite, Diorite, Andesite, Bricks, Mud Bricks
                || mat == 10155 // Cobblestone, Mossy Cobblestone
                || abs(mat - 10191) <= 32 && mat % 8 == 7 // Oak, Spruce, Birch, Jungle, Acacia, DarkOak, Mangrove, Crimson, Warped
                || mat == 10111 // Cobbled Deepslate
                || mat == 10115 // Polished Deepslate, Deepslate Bricks, Deepslate Tiles
                || mat == 10243 // Sandstone
                || mat == 10247 // Red Sandstone
                || mat == 10295 // Copper
                || mat == 10367 // Quartz
                || mat == 10379 // Purpur
                || mat == 10381 // Powder Snow
                || mat == 10419 // Nether Bricks
                || mat == 10423 // Red Nether Bricks
                || mat == 10431 // End Stone Bricks
                || mat == 10443 // Prismarine, Prismarine Bricks
                || mat == 10447 // Dark Prismarine
                || mat == 10483 // Blackstone
                || mat == 10715 // Tuff
                || mat == 10759 // Bamboo, Bamboo Mosaic
                || mat == 10763 // Cherry
                || mat == 10931 // Pale Oak
                
            ) {
                if (textureRad.y < 5.0 / atlasSize.y) {
                    // Discarding if textureRad is too small to fix (somewhat rare) flickering on stairs
                    if (textureRad.x < 5.0 / atlasSize.x) return;

                    // Half textureRad for stairs and slabs to not overshoot their textures
                    textureRad *= 0.5;

                    // P.S: Don't ask me how any of these checks make sense because I have absolutely no idea either
                    // P.P.S: It seems like these checks only work well with default 16x textures but I don't have a better solution
                }

                doSolidBlockCheck = false;
                if (normal.y < 0.5) storeToAllFacesExceptTop = true; // Not overriding top face or else carpets look broken on top of slabs
            }

            if (mat == 10669 || mat == 10925 || mat == 10953) { // Wool Carpets, Moss Carpet, Snow Layers < 8
                if (normal.y > 0.5) {
                    voxelPos.y -= 1.0;
                    doSolidBlockCheck = false;
                } else return;
            }

            if (mat == 10072 || mat == 10076) { // Fire, Soul Fire
                doSolidBlockCheck = false;
                storeToAllFaces = true;
            }

            if (mat == 10652 || mat == 10656) { // Campfire:Lit, Soul Campfire:Lit
                if (abs(abs(normal.x) - 0.5) < 0.25) {
                    doSolidBlockCheck = false;
                    storeToAllFaces = true;
                } else return;
            }

            // Blocks to remove from reflections
            if (mat == 10056 // Lava Cauldron
                || mat == 10332 // Amethyst Clusters
                || mat == 10500 // End Rod
                || mat == 10508 // Chorus Flower:Alive
                || mat == 10512 // Chorus Flower:Dead
                || mat == 10556 // End Portal Frame:Active
                || mat == 10572 // Dragon Egg
                || mat == 10632 // Cave Vines
                || mat == 10776 // Crimson Fungus, Warped Fungus
                || mat == 10780 // Potted Crimson Fungus, Potted Warped Fungus
                || mat == 10836 // Brewing Stand
                || mat == 10884 // Weeping Vines
                || mat == 10972 // Firefly Bush
                || mat == 10976 // Open Eyeblossom
                || mat == 10980 // Potted Open Eyeblossom
                || abs(mat - 10562) <= 2 // Lantern & Soul Lantern
                || abs(mat - 10599) <= 3 // Redstone Wire
                || abs(mat - 10701) <= 3 // Non-Solid Sculk Stuff
                || abs(mat - 10786) <= 2 // Calibrated Sculk Sensor
                || abs(mat - 10911) <= 11 // Lit Candle Cakes
                || mat == 10988 // Copper Lantern
            ) {
                return;
            }

            if (doSolidBlockCheck) {
                if (
                    mat % 2 == 1 // Non-solids
                    || abs(mat - 5000) <= 4999 // Block entities that we treat as non-solid
                )
                return;
            }

            imageStore(wsr_img, ivec3(voxelPos), uvec4(matM, 0u, 0u, 0u));
            storeFaceData(ivec3(voxelPos), round(normal), origin, textureRad.x, storeToAllFaces, storeToAllFacesExceptTop, scenePos);

            float lodScale = 4.0;
            imageStore(wsr_img_lod, ivec3(voxelPos / lodScale), uvec4(1u, 0u, 0u, 0u));
        }
    }
#endif