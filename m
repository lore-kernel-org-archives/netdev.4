Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866833;
	b=UVLFpgNSEhBPwM83qiooIVt87tMOPYbBOSBEnfF6T1mGFbuziXS9NY3nshBXLUYmcdNm
	 z12PFQorJJp4oMegTSHUevegS+PN5lg2CbR3tL+neqbPH4j2vz5ZC3RyPofgOj03lh2rv
	 KPrY5HitnS13J46CKS/bl42V/D+EzJ5FjLe7+oUUmD+v4U9lkTmT1CegP2PdY5kFcKIdP
	 PDKM+ekzYgVBrVp/Tzaj0MFqBArGzvZtvws0bPhjotwmdPgbl+bfadDS5OXgMlvrLxDw4
	 xF5TyfnKrKcuU2DMU6huAngpsvHdWtvjUvPIF5b3G57DL/gcpoU1z0g91KQ6IWN3RKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
	b=f/gc0WSYDBlGWd8IyE4KBKDtg7ex4Jslbm0tVU8SC/gKTtilEibhPaPu37b9IVFzyKKY
	 Lt/w623y5NVoTvjk6DjV7cZJQDiz/5HbbztPVQknHca/o7DQBDAx0ZbZrNtzmZ0nnRQXx
	 sCWBXR3jAimewENGBPql/70rF/uTmcC3ZX7CkN4LumDhS8JJwfHagIROgzvmsLaXukXld
	 mR0XD4jQjEdKEFZvukPVuBoph6RSuofgfE3ArveYhlNf4b09yGp8ykZlA9qO2QAYjS775
	 qvWq6BprkOscnWExOJpRyYt6cqIs1PMvtcz2BzEzNfpiZN3nEEdacBpHj0sED/P/uCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ixTtt8L8;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1273606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1273606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ixTtt8L8
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so288131785a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796866831; x=1797471631; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
        b=ixTtt8L8va64d3VoBTfjUbqvBimnMTyoKsYYf6D55v/lDfitH2phpoyMn4sOA7curh
         zhKW3kl9MFb9xDjvUBsb7dUmOrxUvYos58I6sp3p6oCYjxKKqK3qjzi1LbEnqIjLsvRY
         OWuTfigdHYAZdkxYCSzMY7fn/t3oYDXlyyuIxOWH4q9b/AU7ztp5FFAdgQspZbgi/I0C
         K1o1F/yyedG3pq44oV5sFw558/WP/fc5ME6uH49EWHFkPqnqTsqA0mK+nHL3Q5VLwdUm
         VhGzufkM6Tkz/lkiN7YbtTANGiIx7tDixpRbxHWRyKOdVqjf5s8YQUHtHQxHsv94g390
         5Y+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866831; x=1797471631;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHYohqNiAxDWK4egHji/Kao2PCdERmizy0YQHmtwxA0=;
        b=OG9bw0cKUCLvs7YT4ukt58JW+SSZfqjaZc8x3V+8CHq3msjaWouQYw+ZWjdTUB1ZY4
         jSJph8hytNrQxtcyAYQmt7sdV+qvFXncDSgUFqJcs1498e4ItJKYzXSAR/ZaAmOCnzVL
         PhCrKRvu4AJ2SblxK9WDh8FP8lObYAsIUWWZ4/Da3PuM2qTMb90Y/z3naJjE/aH/Qi7B
         h7ctehKRVX6OfSKCg9rX6pQ2JjAtgh/plpD9WBbQMgEvSf+3et8+QcN8MNHzWkNBVU8V
         AISnv8WIv65W3DqDjAudNfVe24cSYUokmoMn4RUH7IpwfB6tZbZT6U5goetQ7bgQK23B
         ki7g==
X-Gm-Message-State: APuU4Z9YcGwILulbeBSuBgLBQoqMaPKQi716xBStg0YbjvjJOBzy8OIu
	Vg/wwFVteo8CNLHQ+DnrDH/6sNCA8pBB+PRLzf2mpqVTW/96+YtutWOY7jkmYoCTFfq+fcB0wRE
	eT9wtF/CGAA==
X-Received: from qknpy22.prod.google.com ([2002:a05:620a:8796:b0:93f:c1b:9052])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:408f:b0:949:730b:53e9
 with SMTP id af79cd13be357-94ac2e714fbmr877346285a.31.1796866831361; Wed, 09
 Dec 2026 17:40:31 -0800 (PST)
Date: Wed, 09 Dec 2026 20:40:30 -0500
In-Reply-To: <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202211046.3007751-1-poros@redhat.com> <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com> <willemb.7a267629888f@google.com>
 <0058b894-05dd-41de-8cc5-16d8476426fb@intel.com>
Message-ID: <willemb.26840405e7fc6@google.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: Willem de Bruijn <willemb@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Willem de Bruijn <willemb@google.com>, 
	Petr Oros <poros@redhat.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
	Alexander Nowlin <alexander.nowlin@intel.com>, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org, Ivan Vecera <ivecera@redhat.com>
Content-Type: text/plain; charset="utf-8"

Tony Nguyen wrote:
> 
> 
> On 12/9/2026 3:13 PM, Willem de Bruijn wrote:
> > Tony Nguyen wrote:
> >>
> >>
> >> On 12/9/2026 2:18 AM, Petr Oros wrote:
> >>> Hi Przemek, Tony,
> >>>
> >>> this series is marked Awaiting Upstream in the netdev patchwork and so
> >>> is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> >>> [1], so neither is in the netdev queue any more.
> >>>
> >>> Arkadiusz reviewed v1 of this one and Alexander tested it on
> >>> intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> >>> reviewed all four patches of [1].
> >>>
> >>> Could one of you ack them so they can go to net directly? If you are
> > 
> > Why do these patches target net rather than the usual Intel process
> > through Tony's tree?
> 
> There were some recent changes [1] that netdev would apply Intel patches 
> directly with a review tag from an Intel maintainer or, coming soon, 
> select reviewers.
> 
> Thanks,
> Tony
> 
> [1] 
> https://lore.kernel.org/netdev/20261125124652.3843638-1-poros@redhat.com/

Thanks Tony. Applied.
