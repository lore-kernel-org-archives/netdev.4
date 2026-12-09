Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799462;
	b=QomHZH0y0F7NJ65nQYvblmTUyPd6sAXwam4ZB5K5ybR6LvGfQyq1kvkvZ0qt/ZsHTh/c
	 Ir4me8/M3mH6Sp++QGHHBmgt76czC6q7U19ZNXlA6G2EHxzSIDQVCjJFtJzjYKUPGcpFs
	 Tjp0CP0/00Eal3SJbbV0dauyT/LN7xkqmWgINEyawVRX90rvmosUDA+sfIGSmoxo23tG8
	 kTTZU14f+jBK7yPBe2yUhPqHwJIkcANM7rJAUdKa1ZiU+dpIKwMAD9ShhQzMLwHYyVrad
	 YqzmNVis4zTMNai9m/c+9q026slwpAWWx094I1GyvW8q8UzfZP4X5GbCiG1+wyTJgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799462;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zrRRCIuoshLfCM/0HWOzXUPsCTIvUbbWsCIJ6bU7C/M=;
	b=W6zR3D6QigGXN1XzyUgq6jX44PLFJe7+wEGP/imJSX8sGbpm3qwi3fYz3VTTynuKNC2F
	 ohpDg/W16VrJ7A1gQv/hcKAIF1TFBmOTm30LD8+dVmNN72YpHKMtktVs4ScKE9wQNGUrN
	 H0MxpVRrS03RZ6joPxqk63Ipqnl9UtSDNmMP0OhIdaLUlM5lPbkY/glO04fnTlbtHGaAk
	 Z05WpNTcx/BsilGkTrBlTb8TbBn8JLWHAfwBalr7aIvHe20og6dlYTiBKybmaJFtRDDFz
	 Mq8fJBb9wb8oNxyWTToyA5OsyTFBxUN0R8ojzTWWdkJnowzK/ewGL2ro6+TMF6yJXSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FrtWNb01;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE8E606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 06:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FrtWNb01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796799461; x=1828335461;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zrRRCIuoshLfCM/0HWOzXUPsCTIvUbbWsCIJ6bU7C/M=;
  b=FrtWNb014ainwFzO2IrPISi0jgK6cf89CVCvDI012Z20dMfJNvvH7XOL
   DxZydZXi4nEQ9Fy9xWnJ3v6nrqI3OazZIdVUTe42gl0Gsl3C+m0tbYkag
   G9VuKz4bzjKB0xLgtr0jGbk4a/VZbdYfuCvZwWRIir6Kmtd+qIG4ZU//u
   7pYjOy/bnr7zv0W8xqSkWDkiOsYTgUfKIVUVPO5E0YHwTJvCUTXE8QgZl
   N8kM7GLyk5FCe5fJWYUnriv9pSGo6U73FYHeKaWHfvQekD5qOUwmVlHRg
   xS48o8BzcdiaYwJSuQVzGtiwKCaG92jv7jU6zmsVO3PfHVYMVWL3s/eqx
   g==;
X-CSE-ConnectionGUID: 68FCTzBvQcaX0i3Pb2pUXA==
X-CSE-MsgGUID: ZjSpjkveSFSU0pK6S4ltag==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679087"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5679087"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:57:40 -0800
X-CSE-ConnectionGUID: l25fQow4R2mBDpl9I1bJEA==
X-CSE-MsgGUID: +L7VSXoaSt+uX9R7q6UZ1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15599616"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 22:57:38 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id D505099; Wed, 09 Dec 2026 07:57:36 +0100 (CET)
Date: Wed, 9 Dec 2026 07:57:36 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	YehezkelShB@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	westeri@kernel.org
Subject: Re: [PATCH v3 1/4] net: thunderbolt: Fix race condition when the
 link is torn down
Message-ID: <20261209065736.GG210128@black.igk.intel.com>
References: <20261130113657.3440005-2-mika.westerberg@linux.intel.com>
 <179612746262.3146.10789958014998165383@kernel.org>
 <willemb.366081f3de677@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <willemb.366081f3de677@google.com>

Hi,

On Tue, Dec 08, 2026 at 10:42:48PM -0500, Willem de Bruijn wrote:
> Please respond to these high fixes.
> 
> The pre-existing ones are not a blocker for the series, but please
> review those too, especially the peer-triggerable UAF.

Sure, I'll look into these and plan to send v4.

pw-bot: cr
