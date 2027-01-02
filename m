Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892248;
	b=chYh1K1dcNrNSvng5+zwq805hb+rLaMOOmXmGukCVZcK1R5KymThVbCaiNCq7HavrKjg
	 +fVurSFbD0c4cmx7PayX+YkSD0rMu3QeRbQn2mK3cKe5BvBpGPm0PjSLe1gDt/1bUID51
	 cFCULCB9LiTfny4U9rRQYRh30g6/8pnscxL3ZyfeBnU6mfjXkaf573yPNLfwrHRWnwSe/
	 7nYWkbrXeVeYKl4MaPjsOUNe1kNorRgcyirUzOiWDJU9xBcmQzRe8EaVdy5MxQnzEzFD9
	 jcGF0FKH+Bpixjs2sHolyKIIHpuy2eGdziDhASTzgisvEk+QRaxhOnZjy318Ru91nMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=peF9HTRXilBuJvFbYMRXUTdhqpCzWA8ffjoQTZ1UoNo=;
	b=zjNtXDfGXlCct+xXnsidf/t2Q23cUxdXbucUwt+p3YxDFG0YqZLkJjBQvWGLq8LsW1VX
	 LNq5Xp7O3s7aTDn5dks2RW+eck7aoBhizOL/Lf54guk08uv2rAeksHj1LSsk7FI5sIuRE
	 GX98AW31aRE1M5cciuWm1bnytmdgl1CdJMXBZ52uvoZXqXy4qIAOnIlhor5Dowz/bwnvd
	 xjlOpCuBArAHFkaQkIdODKyA2Pcj6FuPAEyA+MYrx2LQYgJ7UV9tH6xHcHobZP+C1oNeY
	 HJvwm6qg9pRErT/8awZAXp2Hpc1dM33uLXdFuIXvh7J1ThnltkzuFHxWGvI7RnxRBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m0AED9HB;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90891606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 12:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90891606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m0AED9HB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=peF9HTRXilBuJvFbYMRXUTdhqpCzWA8ffjoQTZ1UoNo=;
	b=m0AED9HBXgVR5R4Vgp/rAV/ZCvsQOsbRfhylqZaqduwUlUcaXsR5zGfPmWQpwj
	G3u9+WlQHRJ3kT/uuXUnnTWeZHoGcQvIVdkrXCLYNF8RzyHZLYnlftVI8xwOOfma
	KzFguH27eXyo8h8V0ZFodqaeyBIIBRsbyY44HcjmS5vDw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnL1OI6jhrLFP9Sg--.21376S2;
	Sat, 02 Jan 2027 20:16:10 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>
Cc: <aleksander.lobakin@intel.com>, <maciej.fijalkowski@intel.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: [PATCH net v2] i40e: validate DDP profile layout and section bounds
Date: Sat, 02 Jan 2027 20:16:07 +0800
Message-ID: <179889216755.16.4099989161284151507@163.com>
In-Reply-To: <179870920765.26450.771106125160111900@163.com>
References: <179870920765.26450.771106125160111900@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnL1OI6jhrLFP9Sg--.21376S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3urWrAr1UAw4kurykXF1kXwb_yoWDuryxpF
	y5WFyUKr1ktrnrG34UXF48uF4rK39xJFy3W3sxWasYywnIqF4vga1UKFWFyFn8urWkAw1a
	yw1DuFWrArWkZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFv38UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7grFBGs46orZtgAA35

i40e DDP loading trusts profile metadata from the firmware file:
device_table_count, the NVM count, section_count, and section offsets are
used to calculate pointers without checking that they fit within the
profile buffer.  i40e_ddp_is_pkg_hdr_valid() also accepts segment offsets
whose generic segment header extends past the end of the package, and its
size calculation can overflow 32 bits.

Pass the remaining profile buffer size into profile validation and verify
the device table, NVM table, section table, section headers, AQ datalen,
and MMIO section sizes before dereferencing them.  Validate the metadata
and profile segment headers and keep the top-level segment size arithmetic
safe on 32-bit size_t builds as well.  Check the package minimum size
before reading the version field.

Fixes: cdc594e00370 ("i40e: Implement DDP support in i40e driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
- Bound segment_count before size arithmetic to avoid 32-bit size_t overflow.
- Use nvm_cnt >= ... instead of nvm_cnt + 1 to avoid 32-bit wraparound.

--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -4895,27 +4895,43 @@
  * @profile: pointer to the profile segment of the package to be validated
  * @track_id: package tracking id
  * @rollback: flag if the profile is for rollback.
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
- * Validates supported devices and profile's sections.
+ * Validates supported devices, profile layout, and profile sections.
  */
 static int
 i40e_validate_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		      u32 track_id, bool rollback)
+		      u32 track_id, bool rollback, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
+	struct i40e_profile_aq_section *aq;
 	struct i40e_section_table *sec_tbl;
 	u32 vendor_dev_id;
 	int status = 0;
-	u32 dev_cnt;
+	u32 dev_cnt, nvm_cnt, sec_cnt;
 	u32 sec_off;
 	u32 i;
+	size_t table_off, sec_tbl_off, sec_arr_off;
 
 	if (track_id == I40E_DDP_TRACKID_INVALID) {
 		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid track_id\n");
 		return -EOPNOTSUPP;
 	}
 
+	if (profile_size < sizeof(*profile)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid profile size\n");
+		return -EINVAL;
+	}
+
 	dev_cnt = profile->device_table_count;
+	table_off = sizeof(*profile);
+	if (dev_cnt > (profile_size - table_off) /
+			sizeof(profile->device_table[0])) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE,
+			   "Invalid device table count\n");
+		return -EINVAL;
+	}
+
 	for (i = 0; i < dev_cnt; i++) {
 		vendor_dev_id = profile->device_table[i].vendor_dev_id;
 		if ((vendor_dev_id >> 16) == PCI_VENDOR_ID_INTEL &&
@@ -4928,12 +4944,42 @@
 		return -ENODEV;
 	}
 
-	I40E_SECTION_TABLE(profile, sec_tbl);
+	table_off += (size_t)dev_cnt * sizeof(profile->device_table[0]);
+	if (profile_size - table_off < sizeof(nvm_cnt)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table\n");
+		return -EINVAL;
+	}
+	nvm_cnt = *(u32 *)((u8 *)profile + table_off);
+	if ((size_t)nvm_cnt >=
+		(profile_size - table_off) / sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid NVM table count\n");
+		return -EINVAL;
+	}
+	sec_tbl_off = table_off + ((size_t)nvm_cnt + 1) * sizeof(u32);
+	if (profile_size - sec_tbl_off < sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE, "Invalid section table\n");
+		return -EINVAL;
+	}
+	sec_tbl = (struct i40e_section_table *)((u8 *)profile + sec_tbl_off);
+	sec_cnt = sec_tbl->section_count;
+	sec_arr_off = sec_tbl_off + sizeof(u32);
+	if (sec_cnt > (profile_size - sec_arr_off) / sizeof(u32)) {
+		i40e_debug(hw, I40E_DEBUG_PACKAGE,
+			   "Invalid section count\n");
+		return -EINVAL;
+	}
 
-	/* Validate sections types */
-	for (i = 0; i < sec_tbl->section_count; i++) {
-		sec_off = sec_tbl->section_offset[i];
-		sec = I40E_SECTION_HEADER(profile, sec_off);
+	/* Validate section types and boundaries */
+	for (i = 0; i < sec_cnt; i++) {
+		sec_off = ((u32 *)((u8 *)profile + sec_arr_off))[i];
+		if (sec_off > profile_size ||
+		    profile_size - sec_off < sizeof(*sec)) {
+			i40e_debug(hw, I40E_DEBUG_PACKAGE,
+				   "Invalid section offset\n");
+			return -EINVAL;
+		}
+		sec = (struct i40e_profile_section_header *)
+			((u8 *)profile + sec_off);
 		if (rollback) {
 			if (sec->section.type == SECTION_TYPE_MMIO ||
 			    sec->section.type == SECTION_TYPE_AQ ||
@@ -4950,6 +4996,32 @@
 				return -EOPNOTSUPP;
 			}
 		}
+
+		if (sec->section.type == SECTION_TYPE_AQ) {
+			if (profile_size - sec_off - sizeof(*sec) < sizeof(*aq)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid AQ section\n");
+				return -EINVAL;
+			}
+			aq = (struct i40e_profile_aq_section *)&sec[1];
+			if (aq->datalen >
+				profile_size - sec_off - sizeof(*sec) - sizeof(*aq)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid AQ section data\n");
+				return -EINVAL;
+			}
+		}
+
+		if (sec->section.type == SECTION_TYPE_MMIO ||
+		    sec->section.type == SECTION_TYPE_RB_MMIO) {
+			if (sec->section.size >
+				profile_size - sec_off - sizeof(*sec) ||
+				sec->section.size > 0xFFFFU - sizeof(*sec)) {
+				i40e_debug(hw, I40E_DEBUG_PACKAGE,
+					   "Invalid MMIO section size\n");
+				return -EINVAL;
+			}
+		}
 	}
 
 	return status;
@@ -4960,12 +5032,13 @@
  * @hw: pointer to the hardware structure
  * @profile: pointer to the profile segment of the package to be downloaded
  * @track_id: package tracking id
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
  * Handles the download of a complete package.
  */
 int
 i40e_write_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		   u32 track_id)
+		   u32 track_id, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
 	struct i40e_profile_aq_section *ddp_aq;
@@ -4976,7 +5049,8 @@
 	u32 sec_off;
 	u32 i;
 
-	status = i40e_validate_profile(hw, profile, track_id, false);
+	status = i40e_validate_profile(hw, profile, track_id, false,
+				       profile_size);
 	if (status)
 		return status;
 
@@ -5023,12 +5097,13 @@
  * @hw: pointer to the hardware structure
  * @profile: pointer to the profile segment of the package to be removed
  * @track_id: package tracking id
+ * @profile_size: remaining size of the buffer starting at @profile.
  *
  * Rolls back previously loaded package.
  */
 int
 i40e_rollback_profile(struct i40e_hw *hw, struct i40e_profile_segment *profile,
-		      u32 track_id)
+		      u32 track_id, size_t profile_size)
 {
 	struct i40e_profile_section_header *sec = NULL;
 	struct i40e_section_table *sec_tbl;
@@ -5038,7 +5113,8 @@
 	u32 sec_off;
 	int i;
 
-	status = i40e_validate_profile(hw, profile, track_id, true);
+	status = i40e_validate_profile(hw, profile, track_id, true,
+				       profile_size);
 	if (status)
 		return status;
 
--- a/drivers/net/ethernet/intel/i40e/i40e_ddp.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ddp.c
@@ -221,19 +221,12 @@
 				      size_t size_huge)
 {
 	u32 size = 0xFFFFFFFFU & size_huge;
-	u32 pkg_hdr_size;
+	size_t pkg_hdr_size;
 	u32 segment;
 
 	if (!pkg_hdr)
 		return false;
 
-	if (pkg_hdr->version.major > 0) {
-		struct i40e_ddp_version ver = pkg_hdr->version;
-
-		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
-			   ver.major, ver.minor, ver.update, ver.draft);
-		return false;
-	}
 	if (size_huge > size) {
 		netdev_err(netdev, "Invalid DDP profile - size is bigger than 4G");
 		return false;
@@ -243,8 +236,21 @@
 		netdev_err(netdev, "Invalid DDP profile - size is too small.");
 		return false;
 	}
+	if (pkg_hdr->version.major > 0) {
+		struct i40e_ddp_version ver = pkg_hdr->version;
 
-	pkg_hdr_size = sizeof(u32) * (pkg_hdr->segment_count + 2U);
+		netdev_err(netdev, "Unsupported DDP profile version %u.%u.%u.%u",
+			   ver.major, ver.minor, ver.update, ver.draft);
+		return false;
+	}
+
+	if (pkg_hdr->segment_count >
+	    (size - sizeof(*pkg_hdr)) / sizeof(u32)) {
+		netdev_err(netdev, "Invalid DDP profile - too many segments");
+		return false;
+	}
+	pkg_hdr_size = sizeof(*pkg_hdr) +
+		       (size_t)pkg_hdr->segment_count * sizeof(u32);
 	if (size < pkg_hdr_size) {
 		netdev_err(netdev, "Invalid DDP profile - too many segments");
 		return false;
@@ -258,7 +264,8 @@
 				   segment);
 			return false;
 		}
-		if (pkg_hdr_size > offset || offset >= size) {
+		if (pkg_hdr_size > offset || offset > size ||
+		    size - offset < sizeof(struct i40e_generic_seg_header)) {
 			netdev_err(netdev,
 				   "Invalid DDP profile %u segment offset",
 				   segment);
@@ -292,6 +299,7 @@
 	struct i40e_vsi *vsi = np->vsi;
 	struct i40e_pf *pf = vsi->back;
 	u32 track_id;
+	size_t metadata_off, profile_off;
 	int istatus;
 	int status;
 
@@ -313,6 +321,13 @@
 		return -EINVAL;
 	}
 
+	metadata_off = (const u8 *)metadata_hdr - data;
+	if (metadata_off > size ||
+	    size - metadata_off < sizeof(*metadata_hdr)) {
+		netdev_err(netdev, "Invalid metadata segment in DDP recipe.");
+		return -EINVAL;
+	}
+
 	track_id = metadata_hdr->track_id;
 	profile_hdr = (struct i40e_profile_segment *)
 		i40e_find_segment_in_package(SEGMENT_TYPE_I40E, pkg_hdr);
@@ -321,6 +336,13 @@
 		return -EINVAL;
 	}
 
+	profile_off = (const u8 *)profile_hdr - data;
+	if (profile_off > size ||
+	    size - profile_off < sizeof(*profile_hdr)) {
+		netdev_err(netdev, "Invalid profile segment in DDP recipe.");
+		return -EINVAL;
+	}
+
 	pinfo.track_id = track_id;
 	pinfo.version = profile_hdr->version;
 	if (is_add)
@@ -360,7 +382,8 @@
 
 	/* Load profile data */
 	if (is_add) {
-		status = i40e_write_profile(&pf->hw, profile_hdr, track_id);
+		status = i40e_write_profile(&pf->hw, profile_hdr, track_id,
+					    size - profile_off);
 		if (status) {
 			if (status == -ENODEV) {
 				netdev_err(netdev,
@@ -371,7 +394,8 @@
 			return -EIO;
 		}
 	} else {
-		status = i40e_rollback_profile(&pf->hw, profile_hdr, track_id);
+		status = i40e_rollback_profile(&pf->hw, profile_hdr, track_id,
+					       size - profile_off);
 		if (status) {
 			netdev_err(netdev, "Failed to remove DDP profile.");
 			return -EIO;
--- a/drivers/net/ethernet/intel/i40e/i40e_prototype.h
+++ b/drivers/net/ethernet/intel/i40e/i40e_prototype.h
@@ -448,10 +448,10 @@
 			     struct i40e_package_header *pkg_header);
 int
 i40e_write_profile(struct i40e_hw *hw, struct i40e_profile_segment *i40e_seg,
-		   u32 track_id);
+		   u32 track_id, size_t profile_size);
 int
 i40e_rollback_profile(struct i40e_hw *hw, struct i40e_profile_segment *i40e_seg,
-		      u32 track_id);
+		      u32 track_id, size_t profile_size);
 /* i40e_ddp */
 int i40e_ddp_flash(struct net_device *netdev, struct ethtool_flash *flash);

