Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123027;
	b=L6YwU7Ug7kN4e5aE7vWy3tjqPOA8nZSpvkGPLH3AyyEfQg7hnCo32YjMqmHV4EGNk3S6
	 80qI1RGGQ+g18SHlXidCsOouUyGRIY4mG1kzXhGQaqjmhP2grab6ED2GJrQNKtnCqYTvj
	 EJnFOGwHZH39OoMFzffIIYn0l2nJg35ahaY/c4m4djO7YSscTlqQ7Xf7jgfaKj3bG9d+h
	 d1u8UtnEGO+Y+y2wVM+IIKKwJpDJLlJKpZqV8eP1BlILZt2PDNkZmvqbDder8uTge59EJ
	 HC8NGeeLvV0sZPf0MZQXvnzKpOpPWcIADYmUNqORGJO+IWJ49ODgm3QHJ0DIhS2DF8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9WUUDepbLa6LoyZivM2xUXe6JbP0zUUNYVNjAFkRqVE=;
	b=mo7xzINJ0sCVaQlpm1P4w64karjoSrHVC3ar6CjXEED8wCTU0/dN43lUz7eKzFJjF4qh
	 PxvhAJTx5tmNIjPfjUWyKTR2bADfvUHFyCpUgz4KuVSirNkHUf3QXj5SkTpMMowxTQo2k
	 MmFifVF6xCMnafIA5ibtSfmTmi9CcxP8t3hogDJ1eDlKMWfofKvtDOGig0tLCXESIckPm
	 3banpHk3H45ls9PlOxJzbmjIlNfoTjR0zMUIufseB0Ivs+TtbrFUTHx9filAAhLEWDm/C
	 7UbfwsJ9R8CfGmH7t1v1Hgnj/PEh34cRPJ+cIHA4Rq/Nt4OGoe0N8uFZp+Z+UBhvhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qerwdwf0;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC59606A327
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 11:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qerwdwf0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796123027; x=1827659027;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mc7RhGopgrvlNpxJVv1WBzCHbJSx4c2zdK9DxEPPrzI=;
  b=qerwdwf0cTGe17Vrpp0/sqArVFbGSiKemQ5PHcFc1P6CbWkSX2ATRrI1
   YN1WaiqwB2TNmkxny7J0VBty9l/unNzAwdbEl/zQYKIhDFWcVF746ZRvi
   Nw67kC9YJ9winBnODKfrZIgbkOmWjJp8c/q4P0voZ4zIGrPGxpG081yJh
   J063TH38weYbNgUMFKNhQAvf/KVWmu9xFU8ZUOyE2/eV/5ACm09oVTHFt
   M8vtzjZ2AvT9P3xlEua0YqW1YARVqTvccWJr5iHstOfcefhzQho2ZhtoX
   kbfDXeHfoqr77Ubc/zLTKE+7HBg5NCmnBXKw5EF2JxRtR367t5z3OnB5l
   w==;
X-CSE-ConnectionGUID: paWtsLyiQiyxKnbRzerOVg==
X-CSE-MsgGUID: QYRHGQEdQKq80tQYcOYf9A==
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="66294070"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:03:46 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 1 Dec 2026 04:03:45 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Tue, 1 Dec 2026 04:03:44 -0700
Date: Tue, 1 Dec 2026 12:03:43 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Alexander Duyck <alexander.duyck@gmail.com>
CC: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@google.com>, <horms@kernel.org>, <kernel-team@meta.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>
Subject: Re: [net PATCH 3/3] fbnic: Only create a FW coredump when the user
 asks for one
Message-ID: <20261201110343.3m7qt2ylamvjs7tm@DEN-DL-M70577>
References: <179555657536.7867.497419917946087787.stgit@ahduyck-xeon-server.home.arpa>
 <179555668160.7867.3912507721876362358.stgit@ahduyck-xeon-server.home.arpa>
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
In-Reply-To: <179555668160.7867.3912507721876362358.stgit@ahduyck-xeon-server.home.arpa>

> From: Alexander Duyck <alexanderduyck@fb.com>
> 
> When a fault is reported to the FW health reporter, devlink takes a dump
> and the dump callback requests the FW coredump with the create flag set.
> If the FW has no stored coredump, it creates one from its current state
> and writes it to flash. A missed heartbeat on a healthy FW, for example
> while the host is stalled, then produces a coredump that looks like a
> crash.
> 
> devlink passes the report context to the dump callback for a reported
> fault and NULL for a dump the user requests. Only set the create flag
> when the context is NULL, so an automatic dump returns the stored
> coredump or fails if there is none.
> 
> Fixes: 005a54722e9d ("eth: fbnic: add FW health reporter")
> Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
