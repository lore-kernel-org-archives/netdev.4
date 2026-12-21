Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841687;
	b=fzH9HwJZ9z5UiK/64l62dgE703NDIzi3j6xnxioo9+O6nY/OX6d0SdOvKKfuY4q7QvVK
	 MEUaPTRmbn5+Nry0MbbrCjFlL5sLEckySylJdR4nucGBdV5SHRJDSiu0zf1ZevSNNq82p
	 f6xJggrCkbK9WMpPPA4ME/1JA1ZUUp0N5iUMF5BRCJ5YEm2JshkOZ1uxhifZVjfqsM3Te
	 3ykl16KrwdrKEfAU0oSUqj+/3ILgQ/fJxS4/uRRN6zeKPbK5b5Djjl1edDwXG43ejNRXw
	 Eup+456y22QEuV/80i/LDPH1cDlUQZiQucCsIa9Ln9nk2o8ukSlsmHS1FoNYpnwFb5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841687;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Date;
	bh=V5uIg27rAHyeqOY/kL+NawI00JMQ8ZM1eB3R44MellA=;
	b=semCQB4TyeoEg0GWV+7L1CeTdY81wZ7td5YL71JrwMF9L4eIPhAQ7qm5lrm30BtZByCc
	 GH5Zm4VYT2SUzKz7b05+pQ8UxSkM4pus+tNZtLTBdFvKD5YADhiwmIcHFjuU261UN47aB
	 Ao62uN+sKIZut2SpLc0rgm4XtCZ8LKogxR6nCoB5xClm6stwOcnICgQgsdq+0zToWh7jm
	 b8UEqQba/VXO66c75S7FwTGWtXoVplesit+H5/LRWyLswAVO28Si4Zc7RQDJAup9r2cGf
	 SU9PzwNbrvf8vP/E8cGfr2w/tx/mW/7hr8ljfttS48FCAe2F/ZpkXwhg5JINF4dEC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d5v2Cpm2;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CEB606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d5v2Cpm2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797841677; bh=V5uIg27rAHyeqOY/kL+NawI00JMQ8ZM1eB3R44MellA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=d5v2Cpm2mYJxlhrDlQVcPm0yxMz5266a4Km926BpL0sGP+0RegQh3aTW2F0/k2Vwj
	 My8SXDdtDTK0Fd4RFLV79fVEXVBZZpGBEej/mAAQzPG/W1Sg4qflmizBjR94f4YxW4
	 X+OixH2XJEaKgxkSDYXHm8EcG4nmLmfCCFAzMdG0=
Received: from [192.168.1.81] ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 6F60A626; Mon, 21 Dec 2026 16:27:54 +0800
X-QQ-mid: xmsmtpt1797841674txhb3h6xg
Message-ID: <tencent_D00567AD8090267C8205BE52E3197B0F4706@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+jCsbkNMce4/AMRF9+fYq2a9Ro8h3US8uaVjYIvQFtAXj5nBcNb
	 nhuLbggOMDlg7lNswfyDJwDcbdjtpiu6aTNWMVeVLJCQXrV3J14kF/B1E/DPKhvMD+HxpDwBadYn
	 ecDXX14A49cCSAXR73rQPpvBLwzcXobsCy4xbfBv9EIn1s3ShqPaNMVTZ+T1EW6YZYmbBAVUYVve
	 L2tKK1LnWM3Rn/ZH3iqrGuVvWHZKlXQcpa+w9P3I9P43UznunC57j7S9WxY3aQ1PtDUyMUt7uZLz
	 J6h4BmU1fnG/Jn7nqZNe6ixXpZVZhIw3nmj5SpBPAe0xH7xV6hkSRwQNg42xQK9FxtiTZdtiq3XJ
	 exB0LyOxUQW1/lIOIBJ0NO3NCqtTs0sU/CN+G6cZODLTqhIv17CFS0aIgG6V3k7bpF7sQA35AOBo
	 tzhWyFajsA2xxrHq6CdSFIwqTn7T1wZ+t0mkoDVGh5VCzY03AhogsIkbqHDITQl2NeAGdGWjqLfQ
	 mztuQiPmFbv518Nm/MHxoh92C2B9DyCgK0IebuVp6aiqkBC01Qw7AngYyUMVS7VEjlqeX8RSvikI
	 XOc3h+B3U9vJQKbdU3WRkW2IGrANUkwshAHuzPsfCIb4JGe51bnWtQXeboTKGR10gp1oYhHG4diK
	 gDwf3nc9zzivqXZ0l6ZN3x6ZEGFTTVtMb9x80tRg+8L4akrutRpeU3dcke4BWYqp7T2cMns4BTyc
	 zU64B3PeXoW1E3QnlKvFmx2I09F8wi6UpXJwy3Z0PYrvPd+ssEwLokGMauBPtvMoOEtyLhgf7YCV
	 uptGl7zW4M92ItFhUgcXFafpZImRhNEm/xtcv4Zf7ZHjXt0PO6eg0vWCkrDndNKvdx/+5EnVIVlv
	 dN7TcLJlj+2sUPO98qhKjveHfrVObRiicNA499ufZ+ljroCy8OKJV7+03s/vwYnRIsXe2sERkyh9
	 rjm2Loal+Kz43m0DxNxH0XwRUNEMDSOgkkQv2YImZtsjwfjnWtn+LfEz0ku2J7KgQX56kH1Jn3w5
	 9e3gnrbuaNTqNt8hVXdUFbN+lkca3VI9qXIM2txPh6KqmzQ0w7b5lPxkUDgVljYlrHVE2bhg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: netdev@vger.kernel.org,
    David Ahern <dsahern@kernel.org>,
    Ido Schimmel <idosch@nvidia.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Stefano Salsano <stefano.salsano@uniroma2.it>
Subject: Re: [PATCH net 2/2] ipv6: sr: check destination address during SRv6
 HMAC verification
In-Reply-To: <20261221035653.c1a4f50297b167de355f0de6@uniroma2.it>
References: <tencent_DADFAA718BBD8FC3999352E0425323411505@qq.com>
 <20261221035653.c1a4f50297b167de355f0de6@uniroma2.it>
Content-Type: text/plain; charset=utf-8
Date: Mon, 21 Dec 2026 16:27:51 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

Hi Andrea,

Thank you very much for testing encap.red, l2encap.red, and NEXT-C-SID
on net and pointing out these regressions. I agree this patch is not
ready as-is, so I will drop it from v2 and follow up separately once we
agree on a design that preserves existing working configurations.

Regarding your specific questions:

1. "or at a different segment" in the commit message:
   No, that wording was imprecise on my part -- thank you for catching
   it. Since RFC 8754 section 2.1.2.1 intentionally excludes Segments
   Left from the HMAC text, HMAC verification cannot prevent skipping an
   earlier segment in the same authorized segment list. What I meant was
   replaying a captured signed SRH with an arbitrary destination address
   that does not match Segment List[Segments Left] (for example,
   diverting it to an unauthorized End.DT6 SID or local address not in
   the segment list). I will fix that wording.

2. Wire compatibility of adding D/RESERVED to seg6_hmac_compute():
   You are right that changing seg6_hmac_compute() unconditionally would
   break interoperability with existing kernels using the draft-05 HMAC
   text. Any change to include the D/RESERVED bytes would need to be
   explicitly opt-in (for example, a per-key flag/attribute configured
   via netlink, keeping the current draft-05 layout as the default for
   existing keys).

3. Preserving encap.red / l2encap.red and NEXT-C-SID:
   Your testing highlights two constraints that make an unconditional
   daddr == srh->segments[SL] check in seg6_hmac_validate_skb() too
   strict for current Linux deployments:

   - For reduced SRHs (encap.red / l2encap.red) with the draft-05 HMAC
     layout, the first SID is omitted from the segment list and the D
     bit is neither set by iproute2 nor covered by the HMAC. At the
     first hop (SL == Last Entry + 1), a receiver using draft-05 HMAC
     therefore cannot cryptographically distinguish a legitimate reduced
     SRH from a replayed packet with SL raised to Last Entry + 1 and a
     forged DA.
   - For NEXT-C-SID (RFC 9800), once an intermediate node shifts the
     argument into daddr without decrementing SL, daddr no longer equals
     srh->segments[SL]; and as you noted, at the terminal SID (End.DT*,
     End.DX*, or a local address) the receiving route may not even carry
     NEXT-C-SID flavor metadata.

   Also noted on the ordering in ipv6_srh_rcv(): a future check should
   not silently preempt the ICMPv6 Parameter Problem returned for
   SL > Last Entry + 1.

Before writing another version of this patch, what direction would you
prefer? For instance, would an opt-in mechanism (such as a per-key
RFC 8754 HMAC format flag that authenticates the D bit and enables the
RFC 8754 section 2.1.2.1 DA check, or an explicit strict verification
mode for non-reduced / non-NEXT-C-SID deployments) be acceptable, or do
you see a cleaner way to protect the DA while keeping mixed old/new
nodes working?

Thanks again for the detailed review and measurements,
Yunzhi

