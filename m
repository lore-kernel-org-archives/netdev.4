Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971925;
	b=RgIKbUir63jcsMJnCG96Uhd7urH/g1NPC9pKB9KqRb5ne2zg6O8X5zUicDdR0Xm2CV6V
	 QrTeY+K0VwDmSGRG3UGqkf6z/xFlL/tEPfFlu61WnPcWOSNRpBJP8jo8g5KJ4vAGWI3kn
	 O3dK574nhvw35OCZJ+XP8wPkun8KrqwEq1N5JShHNU9bVk5e5fiYt2ZAgmgdlnxTQlBsd
	 hV1kjk1zGV//Pw/xbxfkSA7DiDNFnPHHHAvM9rOjEkkp53n14q1eujsXH7dn2w9EU1b9o
	 U92BvX2N/ZJsMbxd96XR/zVLtTAb46peWPqSM+3gViLOdQ5c05jQTONw267R6k2Kz0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971925;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=YOBMXD6vfAZgWCeOznWC8WmR6U7AbCvnkZTlyN269gM=;
	b=dxO0YNIQOiDirz8nUQbEyD1eBNoIHHSUgqM7FyCbC/qX9eBJydrRT3sZ9AP1CzCMRi72
	 Qv1KGImT+r+e8MTnNvgiNTSoysX7NiHKxh3uO0qjzg5/0TpLSp6YTHMiSghyU+9FJCS6U
	 UPy4g3n4FH2PU2QlIDsdWTJcXI3UuVUMbyYOJ8NSraDYWDJAXmbyMnkyDy9/IfKEhKdo7
	 pO8CvV9isc2vqw4o3q/1qRJnwiiJjvd4HFz3Faomds7vZAHeLMH29DmYCQQoKCTKO832m
	 2hSOsa2AFjSce/EG+H+MA+xx+q+Pp9ikNMrFTDCTxuDtWRQyBBLO5+ZyEp/YhLhGmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b="q/OULtny";
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26E0606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=q/OULtny
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id DFE142067F;
	Fri, 11 Dec 2026 07:52:01 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id pLxxXUvMZ4bP; Fri, 11 Dec 2026 07:52:01 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 4DA58200AC;
	Fri, 11 Dec 2026 07:52:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 4DA58200AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796971921;
	bh=YOBMXD6vfAZgWCeOznWC8WmR6U7AbCvnkZTlyN269gM=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=q/OULtnyoKlqg3bs8QQUcTz8p3xp9OVsNEi57XIfxHbOVrUGQYts/aKnk3IjFcPwd
	 LlzLRaLUbnsrHLKo0iCRdDPFWl30RbfUanUGzqFuELJtLYBIvb6doBwBWCgIA8vhRH
	 +CTSJc78EWDsW8HBDXu32vI6ZVOUcmoKL05GG5CQfDu5FAQhxYx3fvbEEbnuWh+BXM
	 zwnSk1SzaEeo+DHpCpC0ZthkYf1jcOH2OjLzG1suQRBX+OQy5eZmSIDV7Noe6YNfPX
	 w9j0QaRJezmdfpOOw1oJ+DkpWwPwGd4m7TR6jKcJUHDE5QJEzwDxY6f+mA0OPV9YrZ
	 Lebi1Nbp+3kVg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:52:00 +0100
Received: (nullmailer pid 519474 invoked by uid 1000);
	Fri, 11 Dec 2026 06:52:00 -0000
Date: Fri, 11 Dec 2026 07:52:00 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <da@citrus-it.co.uk>
CC: <herbert@gondor.apana.org.au>, <chopps@labn.net>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
Subject: Re: [PATCH ipsec] xfrm: iptfs: restart the seq read at 0 in
 __input_process_payload()
Message-ID: <axudkHmUp6xgxs0p@gauss4>
References: <91795a30b0868add99b805c1d6004efe@citrus-it.co.uk>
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
In-Reply-To: <91795a30b0868add99b805c1d6004efe@citrus-it.co.uk>
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-01.secunet.de
 (10.32.0.171)

On Mon, Dec 07, 2026 at 01:58:46PM +0000, da@citrus-it.co.uk wrote:
> When __input_process_payload() finds that the seq read has stepped
> past the start of its data (skbseq->stepped_offset), it restarts it
> with skb_prepare_seq_read(save, data, tail, skbseq). skb_seq_read()
> adds that start offset to every offset it is given, but the code that
> follows keeps passing absolute offsets (data). The next reads therefore
> go to about twice the intended offset. Past the end of the packet,
> iptfs_pskb_extract_seq() or iptfs_pskb_add_frags() fails
> (XfrmInError), the next header read fails (XfrmInBufferError), and the
> rest of the outer packet is dropped; still inside it, the wrong bytes
> would be copied into the inner packet.
> 
> The restart only happens when the outer packet is non-linear and an
> inner packet starts beyond the fragment the read began in. Seen on
> virtio-net receivers with a 9000-byte outer MTU: 7,754-byte outer
> packets in two page fragments, the first 2,654 to 6,110 bytes long,
> mostly at the start of a flow.
> 
> Restart the read at 0 instead, so that the absolute offsets stay
> correct.
> 
> Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
> mainline, with per-site counters added: in four iperf3 runs through
> the tunnel, before the fix 249 restarts, each followed by a failed
> copy (XfrmInError +249), and 159 failed header reads (XfrmInBufferError
> +159); with it, 703 restarts and no errors, and throughput went from
> 3.7-3.8 to 5.2-5.6 Gbit/s. The mainline version builds without
> warnings (W=1) but has not been run.
> 
> The cause was found and this patch written with an AI assistant
> (Claude, by Anthropic), working from our per-site counters, kernel log
> and the source; the testing is ours.
> 
> Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel
> egress) handling")
> 
> Signed-off-by: Duncan Austin <da@citrus-it.co.uk>

This patch is malformed and does not apply.

