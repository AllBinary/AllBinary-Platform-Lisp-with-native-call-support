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

(defclass GeographicPathFinderBase (JObject)
  ((f_commonStrings :initform nil)))

(defvar GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone)
(defun GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE ()
  (when (eq GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE :jnone) (setf GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE (GeographicPathFinderBase.jnew_0)))
  GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE)
(defun (setf GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE) (value) (setf GeographicPathFinderBase.jcell_NULL_GEOGRAPHIC_PATH_FINDER_BASE value))

(defun GeographicPathFinderBase.jnew_0 ()
  (let ((this (make-instance 'GeographicPathFinderBase)))
    (GeographicPathFinderBase.jinit_0 this)
    this))

(defun GeographicPathFinderBase.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_searchTotalPath_3) (defgeneric jm_searchTotalPath_3 (this p1 p2 p3)))
(defmethod jm_searchTotalPath_3 ((this GeographicPathFinderBase) _startPathFindingNodeList _endPathFindingNodeList _totalPaths)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _totalPaths))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_searchTotalPathN_4) (defgeneric jm_searchTotalPathN_4 (this p1 p2 p3 p4)))
(defmethod jm_searchTotalPathN_4 ((this GeographicPathFinderBase) _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GeographicPathFinderBase" "org.allbinary.media.graphics.geography.pathfinding")

