;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.waypoint.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointEventHandler (BasicEventHandler)
  ())

    
(defun WaypointEventHandler.jnew_0 ()
  (let ((this (make-instance 'WaypointEventHandler)))
    (WaypointEventHandler.jinit_0 this)
    this))

(defun WaypointEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this WaypointEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_waypointEventListenerInterface)
  (declare (ignorable _waypointEventListenerInterface))
    (block jreturn
        (setf _waypointEventListenerInterface _eventListenerInterface)
        (jm_onWaypointEvent_1 _waypointEventListenerInterface _eventObject))))
(JR.inheritStatics "WaypointEventHandler" "BasicEventHandler")


(JR.classPackage "WaypointEventHandler" "org.allbinary.game.layer.waypoint.event")

