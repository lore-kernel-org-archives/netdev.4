Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028735;
	b=Bf/NkcyaGHd+7EtRhETtsdgXIgZjE4Z4rQyR/lqpfdMjFbLkTFNQSjagS9YoeV13OZcK
	 NmPS8HNSwGZPRoXGkKmY6acSd7HzhOQ6mpWxdZEpuMM6ag7GowP1WGeVRr6oYuLlosZt/
	 zUGmLDbu01l8SJc776Hsx46YP2HYRUU6SEitzBz7lpoqq9m9Ik//j8JtpgyEt4ozn6ZG6
	 TIhVwmWE1qhPRyfRfdsFYlDmY5PA3iZ+HStxWQwxHqjj9Qoa46IOiZ50Ot4Vd1iHXNXAM
	 ctFfZ3mvGmH1F89yytk8w+c2gtMibLAG5ykuwJAclcaq9AvBUlYhHSa7Ygny9LdE5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lHVO1EJhvdCaaMVWPhAOYstbEt0w7dcyxC48pWP/raI=;
	b=MQ+avRNBasGiXDMY0yjHmuxTAw+j7wQnNSwRv/XtntB+lECmo1LM4uuOJaDfUyJwO2vq
	 HkZLgXNmUPhLz4vyQpO107p6l6mzcpOK2PNZMjiI335i8DZTmmPZwXF7QACNcHOP3wy/i
	 p8kzedSFl/6VgobHvmhG/fGGA8YNIB8QJRn5QRHcIwxFN5VMSLnA5sUj0KyHMUesqP/MC
	 I0kBP4eISZl6R+ko/EhJ7LtX7/6pMttmLmuhhwZdK4ESPqV1WjhQYm+SiS5CRS1/HIout
	 XP6menLB1z8p1jbIMQuEau6LSM7ZZD1OH1tvgmOm3CAeNjd0uu88Z/1xNkJGgzdXOrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KhUWAmX2;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B15606A33A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B15606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KhUWAmX2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798028736; x=1829564736;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lHVO1EJhvdCaaMVWPhAOYstbEt0w7dcyxC48pWP/raI=;
  b=KhUWAmX2PMFi4UUmYcNpIMSZ3fZ6P7AT0efkJvFJzqd6haHvJIUTsAUS
   8fOLsRUjUUSHGiBquFsEDlmo+GblWGAYN1cGOZ+U6ZTJyazwIAWsDL8id
   kHwC3tWglEUWE/9rc7QbOX/qWvqPI32eS3Zxp5Np1OBKflym4hpA9ozMZ
   feod+W7sm7XOr4lwb2uhW636lnTiczmr9Y8JJGRKP44D6Dl+Aluh5ujXM
   CLDuI848PQeIOdU/pD4UFtLVgiPSZA4GADuwzbsHXRLUVaBMxrC5QJOx7
   Y06NBS5Iay4Odjpvb6WWXWchN7MW44Wn3N5zNqDB7kyxW/K5b/AINMMxu
   A==;
X-CSE-ConnectionGUID: uMRODwS1QLW4B/DRKfYZQA==
X-CSE-MsgGUID: GIWIe81pRFS8qTofuFO1og==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7161860"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7161860"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 04:25:35 -0800
X-CSE-ConnectionGUID: RKFY1KmIRsGoKr16u981cg==
X-CSE-MsgGUID: PaM9uHIFTW6BwwWkq+9deA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19303496"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
  by fmviesa004.fm.intel.com with ESMTP; 23 Dec 2026 04:25:31 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.244.158])
	by irvmail002.ir.intel.com (Postfix) with ESMTP id E986E2FC48;
	Wed, 23 Dec 2026 12:25:28 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	pabeni@redhat.com,
	Jiri Pirko <jiri@resnulli.us>,
	willemb@google.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Michal Schmidt <mschmidt@redhat.com>,
	edumazet@kernel.org,
	horms@kernel.org,
	davem@davemloft.net,
	Jonathan Corbet <corbet@lwn.net>,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	andrew+netdev@lunn.ch,
	jacob.e.keller@intel.com,
	jedrzej.jagielski@intel.com,
	anzaki@gmail.com,
	brett.creeley@amd.com,
	Petr Oros <poros@redhat.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [RFC net-next v9 12/13] devlink: let drivers register ports without a netdev
Date: Wed, 23 Dec 2026 13:14:41 +0100
Message-ID: <20261223122453.121382-13-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
References: <20261223122453.121382-1-przemyslaw.kitszel@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

devlink warns about a registered port that has no type set an hour
after it was registered, or after its netdev went away. That is right
for ports which should get a netdev, but a VF port in legacy SR-IOV mode
has none: there is no representor, and the VF netdev, if any, belongs to
the VF driver. Such a port still makes sense, it can carry the VF
resources, for example.

Add a type_optional port attribute, that skips the warning.

Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
v9:
 * new patch, to register VF ports in legacy mode (Jakub)
---
 include/net/devlink.h | 5 ++++-
 net/devlink/port.c    | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/net/devlink.h b/include/net/devlink.h
index 5c3589839e08..ea066eddf2ff 100644
--- a/include/net/devlink.h
+++ b/include/net/devlink.h
@@ -81,6 +81,8 @@ struct devlink_port_pci_sf_attrs {
  * @no_phys_port_name: skip automatic phys_port_name generation; for
  *		       compatibility only, newly added driver/port instance
  *		       should never set this.
+ * @type_optional: the port may stay without a type, e.g. a VF port in
+ *		   legacy SR-IOV mode, which has no representor netdev
  * @lanes: maximum number of lanes the port supports. 0 value is not passed to netlink.
  * @switch_id: if the port is part of switch, this is buffer with ID, otherwise this is NULL
  * @phys: physical port attributes
@@ -91,7 +93,8 @@ struct devlink_port_pci_sf_attrs {
 struct devlink_port_attrs {
 	u8 split:1,
 	   splittable:1,
-	   no_phys_port_name:1;
+	   no_phys_port_name:1,
+	   type_optional:1;
 	u32 lanes;
 	enum devlink_port_flavour flavour;
 	struct netdev_phys_item_id switch_id;
diff --git a/net/devlink/port.c b/net/devlink/port.c
index 803429d9a008..ba3810adc054 100644
--- a/net/devlink/port.c
+++ b/net/devlink/port.c
@@ -970,6 +970,8 @@ static void devlink_port_type_warn(struct work_struct *work)
 
 static bool devlink_port_type_should_warn(struct devlink_port *devlink_port)
 {
+	if (devlink_port->attrs.type_optional)
+		return false;
 	/* Ignore CPU and DSA flavours. */
 	return devlink_port->attrs.flavour != DEVLINK_PORT_FLAVOUR_CPU &&
 	       devlink_port->attrs.flavour != DEVLINK_PORT_FLAVOUR_DSA &&
-- 
2.51.1

