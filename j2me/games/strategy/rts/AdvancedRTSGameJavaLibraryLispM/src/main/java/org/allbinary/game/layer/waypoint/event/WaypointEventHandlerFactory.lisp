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
;;;; package org.allbinary.game.layer.waypoint.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointEventHandlerFactory (JObject)
  ())

(defvar WaypointEventHandlerFactory.jcell_eventHandlerArray :jnone)
(defun WaypointEventHandlerFactory.jstatic_eventHandlerArray ()
  (when (eq WaypointEventHandlerFactory.jcell_eventHandlerArray :jnone) (setf WaypointEventHandlerFactory.jcell_eventHandlerArray (vector (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0))))
  WaypointEventHandlerFactory.jcell_eventHandlerArray)
(defun (setf WaypointEventHandlerFactory.jstatic_eventHandlerArray) (value) (setf WaypointEventHandlerFactory.jcell_eventHandlerArray value))

(defun WaypointEventHandlerFactory.jnew_0 ()
  (let ((this (make-instance 'WaypointEventHandlerFactory)))
    (WaypointEventHandlerFactory.jinit_0 this)
    this))

(defun WaypointEventHandlerFactory.jinit_0 (this)
  this)

    
(defun WaypointEventHandlerFactory.jm_getInstance_1 (_groupInterface)
  (declare (ignorable _groupInterface))
  (let (_groupId)
  (declare (ignorable _groupId))
    (block jreturn
        (setf _groupId (jm_getGroupId_0 _groupInterface))
        (return-from jreturn (aref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) _groupId)))))

    
(defun WaypointEventHandlerFactory.jm_removeAll_0 ()
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (length (WaypointEventHandlerFactory.jstatic_eventHandlerArray)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_removeAllListeners_0 (aref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) _index)))
                (setf _index (JR.i32 (- _index 1)))))))))


(JR.classPackage "WaypointEventHandlerFactory" "org.allbinary.game.layer.waypoint.event")

