Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796539844;
	b=13jUwljRmWhcvIdu6n8G02nlkCMUAKsdWnjfaJL+NWEmcGcdOykZnpqLXeEnYgF/jYvz
	 5hLgoP7gNtO66kEdxpzvjeAF8muHSUjTd5pImomSBQaMdn0eAp5EqJuguDsvMplX/GNf6
	 MZOOPVEE7H83ZFE+iD5YD9gpvPizwjpwEQIiWXO3v8OJwR30duV/U8yYypNRciVI7F0Ae
	 wypPA0bZBCIub5rBfY48vuWwg3RNTymOSACLafQfr9DEPdvtGr8AhZI1r7WPiwdW7bk/J
	 v6k0RYLBc49+xbZrLRbGdBhE6dYEgAZFe33rY12QAikYp+omqXf0T2vY1+jy6cvt7Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796539844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=rJGUc0Jk+XcWC3C3/dShxuubGCiCZoiiJm/inmic/G4=;
	b=KuJbrfwBElLw1TYyquVZMhB78uJE0/EZ3it4auM/91RO5LK152A+w2RmddcjtpHLglcR
	 v1tU1RGFhhrtMiKRzxLdpZgXfUag1hcmPVQLI23+zjRcVxbbiMkEGHum6hVu1MpShjX2N
	 aDEGSUkTrDT3hGjyAK/uuvuqji8zWdLS2VqB3deqEP/TKjSTf3qqacSNacF73g1RCyb45
	 hnQ2QWqUUpO2goJEJKg0cTDkYYapchDfvYdtxeAq5DcRMMOasuo8jqE6okr86OSAATNJl
	 18T+Qy5jRUrJokPkTrkkxFM6vwIHsEShKf0xZdPvN4dcO/t3/qYiJfKSX8tvtaX/gDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gn7Zaa+o;
	arc=none smtp.remote-ip=173.37.142.89
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7F6606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 06:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=gn7Zaa+o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1513; q=dns/txt;
  s=iport01; t=1796539843; x=1797749443;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rJGUc0Jk+XcWC3C3/dShxuubGCiCZoiiJm/inmic/G4=;
  b=gn7Zaa+oxWZp6tuUo8oKknzPdgzViZ27tKpl38HAgFAZgqJTZASbhgkO
   E4HbjtiZgkFeYlnhjZHMMSIt4m333z+UeRyIEfucH147j+S7deK7CgvnS
   Z+a77asvlDDJq6T/QCxVuZZ6F/fZqHXZPWOUW8SswLkQ6nJLxRlY3eJYd
   ZMprlB1YkZvMzj6gNP/rJKGlDp8FUNEqKWfOmXKU24MRU+trfEEWp3SPi
   v25f7sVfPe6U/LX72S4J/0kmmMrGgyF1FAy5NiGelEsFZ7bKEQeLw1Zlq
   4Lcl6vRS+YY04p2Szbgdq99OGXGYMJzxT5lGX7ZUCWruufPGDOtcOUuR3
   g==;
X-CSE-ConnectionGUID: +Parl2MJR+6fdNx/dSwB0Q==
X-CSE-MsgGUID: ui8j5ayzSxuv/gZsBIgDgQ==
X-IPAS-Result: =?us-ascii?q?A0BfAwBmBBVr/5EQJK1aHgEBCxIMggULhC1CSZZNA54qg?=
 =?us-ascii?q?X4PAQEBD1EEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBA?=
 =?us-ascii?q?QIBBwWBDhOGXJASAQEBAQIBJwsBRgULCxguVhEIgwKCTicDuhWBeTOBAd5Jg?=
 =?us-ascii?q?XQVgTiNaXYbhGMnFQZ9gRCEEDE+hB9xhXkEgiJ6EpAviXJICoEUA1ksAVUTD?=
 =?us-ascii?q?QoLBwWBJUMDNRIqFSNLBS0dgSM7FxF2GwYFEiAqQENbgRKBA1uBKyZdAQIfR?=
 =?us-ascii?q?C0VgXYCglGBI10CAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDFsMC?=
 =?us-ascii?q?xoFGkcIAgsCDHIoERATHRwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFB2YYD?=
 =?us-ascii?q?UgRLDcVGQQ+bgeVGoQ1glaTKJJEgTifXIQtoWAaM4QEjRSZW5kIo3dohGuBa?=
 =?us-ascii?q?DyBWU0jFYMiUxkP33k9NT8HAgcPApIEgW8BAQ?=
IronPort-Data: A9a23:Off8O61R+OcSHmZ3W/bD5bxxkn2cJEfYwER7XKvMYLTBsI5bpzUPz
 2AbWGnSMv2JNDGjKIxyOYqz80gD75CGx9FnSQdt3Hw8FHgiRegpqji6wuYcGwvIc6UvmWo+t
 512huHodZ5yEzmE4Ef3b9ANlFEkvYmQXL3wFeXYDS54QA5gWU8JhAlq8wIDqtYAbeORXUXX6
 Lsen+WFYAX7gmQsbDpNg06+gEoHUMra6WtwUmMWPZinjHeG/1EJAZQWI72GLneQauF8Au6gS
 u/f+6qy92Xf8g1FIovNfmHTKxBirhb6ZGBiu1IOM0SQqkEqSh8ajs7XAMEhhXJ/0F1lqTzeJ
 OJl7vRcQS9xVkHFdX90vxNwS0mSNoUekFPLzOTWXcG7lyX7n3XQL/pGT3k/J4lC38RNQj9A+
 doIbzw2cTrbvrfjqF67YrEEasULJc3vOsYb/3pn1zycVaZgSpHYSKKM7thdtNsyrpkRRrCFO
 YxAN3w2MEmojx5nYj/7DLo3kOa5i3/wehVTqUmeouw85G27IAlZgeGwYYCLJYzXLSlTtluZ9
 mCb9nXrOQEHKpuQ+yGv032AidaayEsXX6pXTtVU7MVCjFSNy2k7BBQIWF6/pvelzEizR7p3N
 E0Q/icrp4A980ukStS7VBq9yFaNuhMfQNNWH/d87AaO1qvT5QGHLmkCUjNFLtchsaceTDo21
 liPjpXtQzpgrayYT1qc8KuZqXW5Pi19BW0LbigOCwZD4NTnpIwpphPJUttnVqWyi7XdGzz82
 SKHrm48jroSgMoQ1KST/FbbjjbqrZ/MJiYv7wveWiS/6QZwYom6fI+pwVnd8ftEao2eSzGps
 XQZnsGM4fwmDpyXkiGJBuIXE9mB5OuPORXfjERpEp1n8C6ik1aie5xd5HRhJV1kPoMAcDnBZ
 E7IpRgX44ROO2CuK6htbOqZAsIm16X/VtLoSvzZcPJKf553MgSHlAl2bESd2WHFikUgkagjf
 5ycdK6EC3sGBal55CS5Sv1b0rIxwC06g2TJSvjGIw+P2L6aYjuRDLwCKlbLNrB/56KfqwKT+
 NFaXyeX9yhivCTFSnG/2eYuwZoidBDX2bieRxRrS9O+
IronPort-HdrOrdr: A9a23:4JKdt6Hd9RoB16wqpLqEyMeALOsnbusQ8zAXPo5KJSC9Ffbo8/
 xG88506faZslwssTQb6LO90cq7MBbhHOBOgLX5VI3KNGLbUSmTXeNfBODZrAEIdReSygck78
 ddWpk7LsHsBl5nisu/ygy5H9E8hOSjysmT9IDjJ7MHd3ASV0mmhD0JbDqmLg==
X-Talos-CUID: =?us-ascii?q?9a23=3AwJlgkWrmwUKy7E9bx5j/a5vmUYMde2fZllLyGQz?=
 =?us-ascii?q?mB2pPWPqZckC6oJoxxg=3D=3D?=
X-Talos-MUID: 9a23:qyc7/QkWvLulAgmJhZ+hdnp/NZdqvq2/GnsdjItBtPufHw1/Fzik2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,81,1794873600"; 
   d="scan'208";a="915926785"
Received: from alln-l-core-08.cisco.com ([173.36.16.145])
  by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 06 Dec 2026 06:50:36 +0000
Received: from bgl-ads-6462.cisco.com (bgl-ads-6462.cisco.com [173.39.34.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-08.cisco.com (Postfix) with ESMTPS id 9010A1800047C;
	Sun,  6 Dec 2026 06:50:32 +0000 (GMT)
From: Aadityarangan Shridhar Iyengar <adiyenga@cisco.com>
To: anthony.l.nguyen@intel.com
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jedrzej.jagielski@intel.com,
	jacob.e.keller@intel.com,
	aleksandr.loktionov@intel.com,
	rafal.romanowski@intel.com
Subject: Re: [PATCH net-next 5/5] ixgbevf: Warn when mailbox API negotiation fails
Date: Sun,  6 Dec 2026 12:20:29 +0530
Message-Id: <20261206065029.2209689-1-adiyenga@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <179651085969.3148.7211491571062117923@kernel.org>
References: <179651085969.3148.7211491571062117923@kernel.org>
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
X-Outbound-Client-TLS: ANONYMOUS;bgl-ads-6462.cisco.com [173.39.34.78];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 173.39.34.78, bgl-ads-6462.cisco.com
X-Outbound-Node: alln-l-core-08.cisco.com

On Sat, 05 Dec 2026 22:47:39 +0000, netdev-bot+sashiko@kernel.org wrote:
>> This is a diagnostic improvement only; negotiation, fallback and recovery
>> behavior remain unchanged.
>>
>> This is a diagnostic improvement only.
>
> This isn't a bug, but the second sentence repeats the first paragraph and
> looks like an editing leftover. Could it be dropped?

Agreed, that is an editing leftover and should be dropped.

>> +	if (api[idx] == ixgbe_mbox_api_unknown)
>> +		netdev_warn(adapter->netdev,
>> +			    "Mailbox API negotiation with PF failed: %d\n", err);
>
> Will this printed value be misleading?
>
> The err value never holds a kernel errno.

[...]

> Since the goal of the patch is easier diagnosis, could the message say that
> this is a driver code, or translate it to an errno or a string?

Agreed. err holds an IXGBE_ERR_* value, not an errno, so the message
should make that explicit.

> The other messages in ixgbevf_sw_init() use dev_info(&pdev->dev, ...).
> Would dev_warn(&adapter->pdev->dev, ...) give clearer output here, including
> on the later ixgbevf_reset() path?

Yes, the first call happens from probe before register_netdev(), so
dev_warn() on the PCI device gives clearer output and matches the other
messages in ixgbevf_sw_init().

Tony, since the series may need a respin anyway, I can send a v2 of this
patch addressing the above, or a follow-up patch on top if you prefer to
keep it as is. Please let me know which you prefer.

Thanks,
Aditya
