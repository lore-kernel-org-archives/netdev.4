Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643022;
	b=nEeta7xcCkMufpblGz9inoYBh/mJfuzczHdVMm7DvhANvZjN1ehmmoPCmjFJ7JI3FHBm
	 gS7jvBYPP+z7oXg1JAuWL++suOTg6YXWa3MhndM5aoPoatCZywN3Af6Lkj4Nhn63ZF3Vb
	 fxtE1YNzvLFkx5KVbFE44veVJ5n4Ooe5A0PS/wWMW2/qAaR7NfPUi2NIS3ISZezZeRNTM
	 4m/LHg1042KL9ethpQ4x1EsWtcC4KM0gXE4H9KcidulH88BrqbS3xxkVCy+MAY1YDdlpq
	 humqrU8eAPato+KX96+I/mfgiK97d8SiJkf4urtZCswJxCYRXu2r5i5+XuOKIYK3VTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PUKXVf7Kmuz9wT2ZugGQGGVD2oW4juTJMVcoztX1xPI=;
	b=fp4MoHNkpynIKA2foFfXC4YcSiVqKMg/JhiNZnACCCVW6qqrDJGzYl8FZukx5nur3Yaw
	 mpspWult7goV3Dk9UeY7sg77D3GzyL/cAZSlq5bOtYtHdbe7xKZ7/m4GhKt/d7Ap297/i
	 /PrzQbxKsnMBZgYmhbbuCyQE+3jDFaRsi1LEV2nIsmYBXv1ef54pOwpLizg/ch1rAIy8E
	 1zpfTUFBv38f05T7HdP+sJ8160P913VljPPcMyyJR36P933h6mhT62zr3R+O0ZCOL9mrR
	 ZcPrhgSI+x7l4QdkI/T0cXdIOtUIyeN7i6PQVEbqxizPkJz5xgTWG8E6ypsUylRaiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hsi2Ezns;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DC6606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hsi2Ezns
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796643021; x=1828179021;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R7sJf+FoYEpZl7PMlowZmnvONvaZsN9Rwx8klMq/dbI=;
  b=hsi2EznscRnG+dJYwNdFbpNzbYQ6bW6FBzppBsSbdxuTHLOnyus+Hldq
   BhKHABJwXVHshD9xXOvqZEewfpWQ07/XkS/3Mlb58RmoPfLT5X3IW8yuN
   Ntgyc46XuAFFEix8WF9X6OzwZXM0TDnIXxh4TWxks+pl9FJPZkYal/ts5
   yKLg5NvxYsDSmL3ATB5OionemGQPJjgsS2X2VcDXdvvXfwF6KhhujCmTk
   uGmdFiWJuQg9CJG8GrIUNTTndR3A4aQ69s2TEP3N39PlbCJQXByInRWSC
   uvAW8WHDIEkNvgCI/VGMniH5E0SiBGuHhB74kIJH4LJIWBVYsCBEh+gcg
   w==;
X-CSE-ConnectionGUID: eKuAnwckQZi1dqoo7Bi4Mw==
X-CSE-MsgGUID: GvR81/awSA2feD00z2b8HA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="234575440"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 04:30:20 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 04:30:20 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 04:30:18 -0700
Date: Mon, 7 Dec 2026 12:30:17 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: lirongqing <lirongqing@baidu.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Dave Ertman
	<david.m.ertman@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>
Subject: Re: [PATCH,net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Message-ID: <20261207113017.cw3ghm4neg6cawmh@DEN-DL-M70577.microsemi.net>
References: <20261203081338.2175-1-lirongqing@baidu.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>

> From: Li RongQing <lirongqing@baidu.com>
> 
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
> 
> Keep ndlist local to the block that actually needs it and build, use and
> destroy it there. This removes the need to initialize a list head that
> the primary path never touches.
> 
> Found by code review and compile-tested only
> 
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
