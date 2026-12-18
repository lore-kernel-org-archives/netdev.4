Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.247.224.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581892;
	b=m/upoxcdiummtpGR/f67/mhVTR48YPAr/IX4jDjL1gFYDC4Epj5DSimffsOF0iH564Ke
	 ECIuSMy7ciU3SI8rBTf92y79i2ETZbcs+QfPpJQgD03bIgr6hZLs2Dpc7+eCpEqKU4jov
	 PEm6JfB36/BLI74OY6KAsZx8K1RXjf0B/xhyL6rPJDfBLojLEegqS8smPLyHsJa62Y9vU
	 v3IAVANBFkMBRb2fcE/+O1ifX5Afl3WfBqYF9TOS0vHqUM1qALZ0Via15r0MJrIGXRzNt
	 U6gcdVrIiPz3Wmp3uFf9b/XaJf+Ds8LBY8MYiPL58Apr5X9cuiWtpoI8Iamll87X19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581892;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Scanner:X-Spam-Scan-Time:
	 X-Spam-Action:X-Spam-Score:X-Spam-Level:X-Spam-Symbols:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Content-Language:Subject:
	 To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7y0Jw05/jClF7ONVUq9T77+XWPqG1BIdL0ZLwSsn3aE=;
	b=Dn8T+BQHaEthk4nZM+OAgfrDL4R+0qtDJXOi2iV3D4gL4AqCJrabyGew+rSRPDd11hEF
	 vdAPOPxqCmlRV552MOkrpSeWdoUXiisgKxMrS7tPXbfkbz+bGBV60iYt2A+lJGywKCRAv
	 WyqlwOhAsdQwEorF2hcKBtyygi3HFiwBCCfuManD07lF9Nq+YTNulQ2lQv21omn/9cJDB
	 g1quN6VtNEMcGbIEvu90xbepC7+s4SL5qhedsEdvEsjhK6X79HeJQH4b2Fb/PLIErL3X2
	 mSBmZoSxt2ldYvgXLKcXyWzUzkTa67liMzJMXQLQe0nGczQ59KfdzM9Svw6k0cooWXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=petrzalka.net;
	spf=pass smtp.mailfrom=petrzalka.net;
	dkim=pass header.d=petrzalka.net header.i=ico@petrzalka.net header.a=rsa-sha256 header.s=20230917 header.b=ck77lNoo;
	arc=none smtp.remote-ip=77.247.224.7
Received: from mx3.isper.sk (mx3.isper.sk [77.247.224.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E602F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E602F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=petrzalka.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petrzalka.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=petrzalka.net header.i=ico@petrzalka.net header.a=rsa-sha256 header.s=20230917 header.b=ck77lNoo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=petrzalka.net; s=20230917; x=1798186696; i=ico@petrzalka.net;
  q=dns/txt; h=Received:Received:Message-ID:Date:MIME-Version:
  User-Agent:From:Content-Language:Subject:To:Cc:Content-Type:
  Content-Transfer-Encoding; bh=7y0Jw05/jClF7ONVUq9T77+XWPqG1BIdL
  0ZLwSsn3aE=; b=ck77lNooPFwHQlkWrb66EdYySwDuAbXnfIuracilxCCXVZNnl
  O7Mgsml5BismnBfEWxLnyVxXNd5f5E+5lTkSk/JqB94U1bscHPQgRVi7ff88uNuy
  gZsQlSKlPejOjcR7/GRMDBBiLmCH8Fj66n5AqEKgV7IH5Nvcd/hopf3qg/7Lh0rV
  /ix8T+EaxaUhss1AU8lMoxxMM/KB7BzZ2lMv63rvs6pW+CXm8eXqQCjR48FhPs3j
  isUG49EU1sbhRxwS/EEOeRaOD60pJObU65DQ6NPxMJe1MSQ8gJrNQMdPXVctVHPT
  pWxBauGC5iCa1IiJ8qWrU20UjRbQxP04u1/7g==
Received: (qmail 23988 invoked from network); 18 Dec 2026 08:18:15 -0000
X-Spam-Scanner: rspamc
X-Spam-Scan-Time: 0.7792
X-Spam-Action: no action
X-Spam-Score: -0.10 / 15.00
X-Spam-Level: 
X-Spam-Symbols: ARC_NA,
    ASN,
    FROM_EQ_ENVFROM,
    FROM_HAS_DN,
    LOCAL_OUTBOUND,
    MID_RHS_MATCH_FROM,
    MIME_GOOD,
    MIME_TRACE,
    RCPT_COUNT_THREE,
    RCVD_COUNT_ONE,
    RCVD_TLS_ALL,
    RCVD_VIA_SMTP_AUTH,
    TO_DN_NONE,
    TO_MATCH_ENVRCPT_ALL
Received: from 33-224-rev.isper.sk (HELO ?192.168.0.91?) (ico@petrzalka.net@77.247.224.33)
  de/crypted with TLSv1.3: TLS_AES_128_GCM_SHA256 [128/128] 
  DN=none
  by mx3.isper.sk with ESMTPSA; 18 Dec 2026 08:18:14 -0000
Message-ID: <956cc558-74fe-4c8a-a2f6-40ce46fe6c5f@petrzalka.net>
Date: Fri, 18 Dec 2026 09:17:51 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ico <ico@petrzalka.net>
Content-Language: en-US
Subject: netfilter: nf_hooks_lwtunnel can be enabled host-wide from an
 unprivileged user namespace
To: pablo@netfilter.org, fw@strlen.de
Cc: netfilter-devel@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

net.netfilter.nf_hooks_lwtunnel is one global switch, but the sysctl is 
writable in every network namespace. An unprivileged user can enable it 
for the whole host from their own user namespace, and it can't be turned 
off until reboot:

     $ f=/proc/sys/net/netfilter/nf_hooks_lwtunnel
     $ cat $f
     0
     $ echo 1 > $f
     -bash: /proc/sys/net/netfilter/nf_hooks_lwtunnel: Permission denied
     $ unshare --user --map-root-user --net sh -c "echo 1 > $f"
     $ cat $f
     1

Seen on 6.18.51 and 7.3.9.

After this, lwtunnel traffic (SRv6, MPLS) on the host passes through 
netfilter, so an unprivileged user can change how the host's firewall 
and NAT handle it. I'd expect the write to affect only that namespace.

Thanks,

ico
