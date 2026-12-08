Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693851;
	b=vuzggyM86Z3R6nt9bfCI98iSglzN1Zpa640CkvnBTMpjocg5MB+e6AU/mp+ntjpcFex8
	 rc8b9gd5+WbAmLjiOe/ALo7R5PWqMZpH5Bkq1YWCvl+16exjRPhPW1qD1I6rJYuCV1JvN
	 H46xZfY+5Xm4NfBepkmBLSkSSuSkmqRtm1IW0GFyHSNak3WCQi17mAL69fbORX0kRBwP4
	 oa25t5AJeUETrd97o/8tXOxAmG7tAA16I/FgZVDGlMmDNhTJlWnwl/BHOnpz7bJgwD/R4
	 dqm//54/5HP/G+PaYZiKNCMnm5dU1r7RdZ/S9CqXug2/yakQ7NwjMFbov3+Quqv41nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693851;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=q0lyNSBZRc3UXkPyBSPnGBk1v6vPuM5DvCthac8O+vo=;
	b=bqPGfRf61xz1ZBUK+3tfv0eIcaFgRHbWVtuoyG7ytYl7ORCljVDdfAbZyxYYjAzl7dBf
	 6EiM3OIrzj8jJ2kXRtU3ocuzLYS8OCpj5TLOLQZtzR/3yTnSSiNZD4KEYNKyLaXFWVwnT
	 HvAIpN7J9JiUByn19g+EjyS1c21KkHhmL8Y1m8Ax5dB1QH6uNiMD9zXP5N+ZzGFPYxMa/
	 RJfE5YiiR8f0znjmzyQ6RDYnmoZsdse6wJQo/+1zn8CVFjx4cwtjmDiylxDwtgjNHBMc2
	 RWFv+ePs2pNI+Ro8N0+KPf6KKz3Wh1xuDZf2tbaChCEDIxJmSsQwKL1lVMZei0QGAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DEFIGtDR;
	arc=none smtp.remote-ip=91.218.175.140
Received: from mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D8F606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DEFIGtDR
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x/0XueIbo7YLIWqLz2mgB4dMHgY17VdTT5Oi9yuM/WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693849; v=1; x=1797298649;
 b=DEFIGtDRvlDIudCxs0Nv0tzwaltsueAefeF0DcLwtwA0tAxDI66RDUoJ5HjxvkKJx5UkcD+V
 xOCe1K8DT3x9eB5fE3t0KdVMhG+QJ4uDSNqspr8fM6UqDx0mPC4MVbbeP7WenhX+2A/KDJOLUAb
 4AG+41zHnKpzQbEQnthIluEs=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9412b28a1208dbab;
	Tue, 08 Dec 2026 01:37:28 +0000
X-Mizu-Trace-ID: 9412b28a1208dbab
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:37:17 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, jv@jvosburgh.net, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, tonghao@bamaicloud.com, razor@blackwall.org,
	shuah@kernel.org, jiangjiehua1@huawei.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change
 for broadcast mode
Message-ID: <axdfTcwMVkUB6kMz@fedora>
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org>
 <axEqwoKBn16RFXBz@fedora>
 <willemb.39b81eba20335@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <willemb.39b81eba20335@google.com>

On Mon, Dec 07, 2026 at 08:00:41PM -0500, Willem de Bruijn wrote:
> Hangbin Liu wrote:
> > On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 2 potential
> > > issue(s) to consider.
> > > 
> > > Critical: 0 · High: 0 · Medium: 2 (2) · Low: 0 (2)
> > > 
> > > If you believe none of the issues are legitimate, please reply to each
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patchwork
> > > know by including "pw-bot: cr" as a separate line at the end of your reply
> > > (one such reply per series is enough).
> > > 
> > > - [Medium] In balance-rr, updelay is ignored for good after the bond has
> > >   been switched from broadcast mode.
> > 
> > This issue has been noted in the commit description.
> > 
> > > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() on
> > >   LINK_BACK promotion
> > 
> > This is a valid concern. I'm think maybe we should remove usable arrays
> > for broadcast other than all these followup patches.
> 
> Is that sufficient. Notably, no need for the contentious revert patch 1?
> 
> Just keeping usable_slaves unused for broadcast and checking
> curr_active_slave in bond_miimon_inspect()

Yes, the new version I plan to post is drop the revert and just checking
curr_active_slave for broadcast and balance-rr in bond_miimon_inspect().
I'm working to update the selftest at present.

For broadcast mode, I'm also thinking remove the all_slaves for broadcast
mode, as the all_slaves is actually used by 802.3ad mode in ce7a381697cb
("net: bonding: add broadcast_neighbor option for 802.3ad"). This update
could be done later.

Thanks
Hangbin
---
pw-bot: cr
