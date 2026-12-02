;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFindingInfoInterface (JObject)
  ())

(defun PathFindingInfoInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingInfoInterface)))
    (PathFindingInfoInterface.jinit_0 this)
    this))

(defun PathFindingInfoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getStartPathFindingNodeList_0) (defgeneric jm_getStartPathFindingNodeList_0 (this)))
(defmethod jm_getStartPathFindingNodeList_0 ((this PathFindingInfoInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getStartPathFindingNodeList")))

    
(unless (fboundp 'jm_getEndPathFindingNodeList_0) (defgeneric jm_getEndPathFindingNodeList_0 (this)))
(defmethod jm_getEndPathFindingNodeList_0 ((this PathFindingInfoInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getEndPathFindingNodeList")))

    
(unless (fboundp 'jm_getPathFinder_0) (defgeneric jm_getPathFinder_0 (this)))
(defmethod jm_getPathFinder_0 ((this PathFindingInfoInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getPathFinder")))


(JR.classPackage "PathFindingInfoInterface" "org.allbinary.media.graphics.geography.pathfinding")

