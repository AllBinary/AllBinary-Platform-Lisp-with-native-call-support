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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionFactory (GeographicMapCellPositionBaseFactory)
  ((f_logUtil :initform nil)))

(defvar GeographicMapCellPositionFactory.jcell_hashtable :jnone)
(defun GeographicMapCellPositionFactory.jstatic_hashtable ()
  (when (eq GeographicMapCellPositionFactory.jcell_hashtable :jnone) (setf GeographicMapCellPositionFactory.jcell_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))
  GeographicMapCellPositionFactory.jcell_hashtable)
(defun (setf GeographicMapCellPositionFactory.jstatic_hashtable) (value) (setf GeographicMapCellPositionFactory.jcell_hashtable value))

(defun GeographicMapCellPositionFactory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionFactory)))
    (GeographicMapCellPositionFactory.jinit_0 this)
    this))

(defun GeographicMapCellPositionFactory.jinit_0 (this)
  (JR.superInit "GeographicMapCellPositionBaseFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this GeographicMapCellPositionFactory) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let (_commonStrings _allBinaryTiledLayer _geographicMapCellPositionFactoryCanBeNull)
  (declare (ignorable _commonStrings _allBinaryTiledLayer _geographicMapCellPositionFactoryCanBeNull))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _geographicMapCellPositionFactoryCanBeNull (jm_get_1 (GeographicMapCellPositionFactory.jstatic_hashtable) (jm_getDataId_0 _allBinaryTiledLayer)))
        (if (null _geographicMapCellPositionFactoryCanBeNull)
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Creating GeographicMapCellPositionFactory for TileLayer: ") (jm_intValue_0 (jm_getDataId_0 _allBinaryTiledLayer)))) this (slot-value _commonStrings 'f_GET_INSTANCE))
            (setf _geographicMapCellPositionFactoryCanBeNull (BasicGeographicMapCellPositionFactory.jnew_1 _geographicMapInterface))
            (jm_put_2 (GeographicMapCellPositionFactory.jstatic_hashtable) (jm_getDataId_0 _allBinaryTiledLayer) _geographicMapCellPositionFactoryCanBeNull)
            (return-from jreturn _geographicMapCellPositionFactoryCanBeNull))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Reusing GeographicMapCellPositionFactory for TileLayer: ") (jm_intValue_0 (jm_getDataId_0 _allBinaryTiledLayer)))) this (slot-value _commonStrings 'f_GET_INSTANCE))
            (return-from jreturn _geographicMapCellPositionFactoryCanBeNull))))))

    
(defun GeographicMapCellPositionFactory.jm_getHashtable_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapCellPositionFactory.jstatic_hashtable)))))
(JR.inheritStatics "GeographicMapCellPositionFactory" "GeographicMapCellPositionBaseFactory")


(JR.classPackage "GeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

