;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.behavior

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GameLayerBehavior (JObject)
  ())

(defun GameLayerBehavior.jnew_0 ()
  (let ((this (make-instance 'GameLayerBehavior)))
    (GameLayerBehavior.jinit_0 this)
    this))

(defun GameLayerBehavior.jinit_0 (this)
  this)


(JR.classPackage "GameLayerBehavior" "org.allbinary.game.layer.behavior")

