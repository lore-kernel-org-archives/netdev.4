Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942226;
	b=NypTviuGUp8Org8zOlW3KaNEoCV2DjUwfxGLMp2sFJQgUinVl0hxBZ7fhvt5fBFb5KMw
	 DjT9T1HQ+8TZoUI/kQ3tSblCl9dTKcoWY8uDngm+WrzA8Wk1xgLOL1Vb7EAkr4Rj9UQlc
	 GPELYrZ2daEbmpDEiBtK38kP7N+BHHwPY+JRVlUQi7BoppQvMmpUpbWwTk7igqPGphjwm
	 fdfvTP/53OwNjHul3iF+Eh9FbGb5iIq1Y9V9BRhBJ1+Vpl3cqhl3voOh4BZ+tpCeL00HG
	 WkcmZ84ByURHAyWAsjABHxeU6lQQyy+yAyetvV81at2vkA/xj4GrjpMPEUpeApQw4WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wps/gqdyKvMsHBomMMcXPax1kIHjGZwWQolAkPOsI44=;
	b=RzDh81i2luYN9wM2ASLC0Bp7lL5APYFnbJ98KRqB5KqZTl3xBySi9GwaUjNlJN47eSoD
	 pFIzt9XPqUxF9N3b1Ie/cwDgmozkPt0bh+3uNkB1EjOzpHtTNqOWapZYD1rQpwCeNRU2J
	 pkqv8Y+mp8J1KfoXjX8vGSpBjiXTmyTfkzLhms1y8wScOe1BV0kztjAr95qOWl3dQ1xvj
	 25PFKrsgWljPpoZysFwPG+Vk+g1BlsLkJay5JTUNOIyakAGmLgtq4v7Tsdspf1m2Wysk2
	 ji/dUID5kPOn0yAM1ziqiC7M0MXSmdRr5zWDW6WSTgBhsq55CFmRfqmm2jphyzmjyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5y7XHzG;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A59606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5y7XHzG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942226; x=1828478226;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Wps/gqdyKvMsHBomMMcXPax1kIHjGZwWQolAkPOsI44=;
  b=m5y7XHzG1tP9OeWZnEFBc7+V7f3gkDEtE8hWzhrTcs5O1aIFMGnqELpj
   FvZlXj3kkbC8aqMDC9K5wenpNrjvS1L8YBkt2JTpBBjs8DT5GiDC/W/HK
   I2F+ukqPHABW6yweaUdmrvdRiBvKxwShra/Q5SlM+BGZD+kgmiHQPIptC
   b0r+qhgy+qzvzwC/eIDDVA0lm/jUU5bRJPoaDbFwrZPHJqR8VKWYdcjkc
   TMWfGnItzDQOFyvJxsx15aYRM/XFwEFInY/JYq5ahkm6fDsa8AOvISmu4
   fRgbjQL0TYAQjuHRf91JaJ2J1054UJZmCW+0r6XrqtGBFNmJkG7lmPbUQ
   A==;
X-CSE-ConnectionGUID: uFEisLXJQzOXUfBmc6ICYw==
X-CSE-MsgGUID: PuWoofCqSaiiyBkCsAG+tA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945643"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945643"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:04 -0800
X-CSE-ConnectionGUID: IIo9a+TGRciFbjXMWvnE+w==
X-CSE-MsgGUID: OO1lw0CpTcWkvzBiC9FrlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817228"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:04 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	emil.s.tantilov@intel.com,
	dima.ruinskiy@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	poros@redhat.com
Subject: [PATCH net 1/6] MAINTAINERS: add Jacob Keller as maintainer
Date: Thu, 10 Dec 2026 14:36:46 -0800
Message-ID: <20261210223652.891049-2-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
References: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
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

Jake has covered the role numerous times in my absence and is active in
the community. Add him as a maintainer for the Intel ethernet drivers.

Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 4ac71717684f..1c4c8966de95 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13404,6 +13404,7 @@ F:	include/linux/ehl_pse_io_aux.h
 INTEL ETHERNET DRIVERS
 M:	Tony Nguyen <anthony.l.nguyen@intel.com>
 M:	Przemek Kitszel <przemyslaw.kitszel@intel.com>
+M:	Jacob Keller <jacob.e.keller@intel.com>
 L:	intel-wired-lan@lists.osuosl.org (moderated for non-subscribers)
 S:	Maintained
 W:	https://www.intel.com/content/www/us/en/support.html
-- 
2.47.1

