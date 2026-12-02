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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointRunnableLogHelper (JObject)
  ())

(defvar WaypointRunnableLogHelper.jcell_instance :jnone)
(defun WaypointRunnableLogHelper.jstatic_instance ()
  (when (eq WaypointRunnableLogHelper.jcell_instance :jnone) (setf WaypointRunnableLogHelper.jcell_instance (WaypointRunnableLogHelper.jnew_0)))
  WaypointRunnableLogHelper.jcell_instance)
(defun (setf WaypointRunnableLogHelper.jstatic_instance) (value) (setf WaypointRunnableLogHelper.jcell_instance value))

(defun WaypointRunnableLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointRunnableLogHelper)))
    (WaypointRunnableLogHelper.jinit_0 this)
    this))

(defun WaypointRunnableLogHelper.jinit_0 (this)
  this)

    
(defun WaypointRunnableLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (WaypointRunnableLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_start_1) (defgeneric jm_start_1 (this p1)))
(defmethod jm_start_1 ((this WaypointRunnableLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_end_1) (defgeneric jm_end_1 (this p1)))
(defmethod jm_end_1 ((this WaypointRunnableLogHelper) _pathFindingLayerInterface)
  (declare (ignorable this _pathFindingLayerInterface))
  (let ()
    (block jreturn nil)))


(JR.classPackage "WaypointRunnableLogHelper" "org.allbinary.game.layer.waypoint")

