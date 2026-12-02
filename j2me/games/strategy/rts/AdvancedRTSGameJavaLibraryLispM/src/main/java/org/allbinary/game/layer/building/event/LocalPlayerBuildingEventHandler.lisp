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
;;;; package org.allbinary.game.layer.building.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LocalPlayerBuildingEventHandler (BasicEventHandler)
  ())

(defvar LocalPlayerBuildingEventHandler.jcell_eventHandler :jnone)
(defun LocalPlayerBuildingEventHandler.jstatic_eventHandler ()
  (when (eq LocalPlayerBuildingEventHandler.jcell_eventHandler :jnone) (setf LocalPlayerBuildingEventHandler.jcell_eventHandler (LocalPlayerBuildingEventHandler.jnew_0)))
  LocalPlayerBuildingEventHandler.jcell_eventHandler)
(defun (setf LocalPlayerBuildingEventHandler.jstatic_eventHandler) (value) (setf LocalPlayerBuildingEventHandler.jcell_eventHandler value))

    
(defun LocalPlayerBuildingEventHandler.jnew_0 ()
  (let ((this (make-instance 'LocalPlayerBuildingEventHandler)))
    (LocalPlayerBuildingEventHandler.jinit_0 this)
    this))

(defun LocalPlayerBuildingEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(defun LocalPlayerBuildingEventHandler.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LocalPlayerBuildingEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this LocalPlayerBuildingEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_buildingEventListenerInterface)
  (declare (ignorable _buildingEventListenerInterface))
    (block jreturn
        (setf _buildingEventListenerInterface _eventListenerInterface)
        (jm_onBuildingEvent_1 _buildingEventListenerInterface _eventObject))))
(JR.inheritStatics "LocalPlayerBuildingEventHandler" "BasicEventHandler")


(JR.classPackage "LocalPlayerBuildingEventHandler" "org.allbinary.game.layer.building.event")

