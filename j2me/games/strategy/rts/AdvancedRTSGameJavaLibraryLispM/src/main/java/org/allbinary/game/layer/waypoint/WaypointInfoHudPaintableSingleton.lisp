;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointInfoHudPaintableSingleton (JObject)
  ())

(defvar WaypointInfoHudPaintableSingleton.jcell_instance :jnone)
(defun WaypointInfoHudPaintableSingleton.jstatic_instance ()
  (when (eq WaypointInfoHudPaintableSingleton.jcell_instance :jnone) (setf WaypointInfoHudPaintableSingleton.jcell_instance (WaypointInfoHudPaintable.jnew_0)))
  WaypointInfoHudPaintableSingleton.jcell_instance)
(defun (setf WaypointInfoHudPaintableSingleton.jstatic_instance) (value) (setf WaypointInfoHudPaintableSingleton.jcell_instance value))

(defun WaypointInfoHudPaintableSingleton.jnew_0 ()
  (let ((this (make-instance 'WaypointInfoHudPaintableSingleton)))
    (WaypointInfoHudPaintableSingleton.jinit_0 this)
    this))

(defun WaypointInfoHudPaintableSingleton.jinit_0 (this)
  this)

    
(defun WaypointInfoHudPaintableSingleton.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (WaypointInfoHudPaintableSingleton.jstatic_instance)))))


(JR.classPackage "WaypointInfoHudPaintableSingleton" "org.allbinary.game.layer.waypoint")

