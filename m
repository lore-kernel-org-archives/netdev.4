Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303183;
	b=gdr1fA8tRelwI5VkWc2HaOaHNVtLP9/s9h06h4ssmM5faa1Fq09qm7Tt/KOsh93Kpc9r
	 xjLOD1RfRwSvwqPA0WCDMZ21MkvWq3xHJwViIY8zQe4J+M+C4IxDMoA4U/hjQNlkVxPAN
	 MzORdzJIlm6PujjQYasGyS/zYlrYiSovb85Ju7hlSBWDoXA9sOLzlN4sbGI1v3dsfg4uC
	 S8FMW3lMfkyeCXNE3YdpwLgkVMPRAXSiZlTVRh8BXmKgu6V+1+93Iqca3yq4cpDrdazqg
	 qy01HcZBC80bpHknfaZXwAeNN0ymxNzmWKJf8AOhOP0lbjoxx80WV8YFUhnS2oAM6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=oOzELp7bIWGpw9l9MgE/jbL8O9rprJzsdhV4K6+Cb/U=;
	b=CqsrWJn+V6mqbmntJcwPt3wEn3FC5M+ajP7q7aYqrvpc7RWtUAXiy6JVq2Pb+p41iBsk
	 0/w7zmBd51xpF8vb8oeXYYoo6XqFdmFqpK9qMp1/6ibDjlXcRRYnUE/iyAi3YVpMVhEx5
	 sdUpXendDB+5ue3pnzyiHpDxj8GGYmsNHa8Gt//duQHCz36uqie9DA+cFBMZFsXtxMq3e
	 5wHU08Uiryw9i5wVsj7CKsAlF5HzFzj8NYHfB0PuY5jxc7ODur/DmwcI/tYWjaIsuMs6g
	 tcpO4Lt/zFvhYRXJsOUudOYPBmzFTIO6QZLQli2vPWuCo8EvZHv0f/97bCJpH8aKTOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fmEb3n+u;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF089606A32F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF089606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fmEb3n+u
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dfb7ca12so4643696d6.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797303181; x=1797907981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oOzELp7bIWGpw9l9MgE/jbL8O9rprJzsdhV4K6+Cb/U=;
        b=fmEb3n+ucctSXxXuQbAjCMUvSp7HQtyxszHR1kSYU5unhbR66wlVS5Kqpp8R6O/cqT
         PDmBC3LHZgBO1Tmcaq+WKRMFEB54QqgYFKGD+4bQMILzUsB8RM0N9oLH1JyWKu5KolKk
         6jZfXl4i0WR9lKrnOFwJ5Vc9uMhzGRmcSqzb7v72NRqncyGmZu9vCxTVt4fknAr8Wvil
         wcNaY+o6WpuCb/NRvcCbPsGMtv/+7q7iKBG/XtutDPTha5/kPz2ZgF1mtTESnPuFhR2/
         YvqfvI3YiCtyMYYBsUOOv0UpMEDs3kGpWa7xUeASGftw+3O1oVyJ0+2kjy3r495IuDF1
         5XRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303181; x=1797907981;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOzELp7bIWGpw9l9MgE/jbL8O9rprJzsdhV4K6+Cb/U=;
        b=jacoxxQ1KbGBIuEHI0dYzupMfD95ZJNCTSTAnSfU4fY5PCViwxV/J9qBFsY0n2EYMi
         gBMCYKB1UBtMrS3sD8tuVbB+LrbV8OlYgOZWbKA6rpq/IH3TwBDOh0WCdZT/o+wh1IW6
         6zVI2ydAGaWgMsE+O3zs3Ixw9ufHFMEa0rRmdh2TaDqbdA207uvosJxWgRdgutHGRt2m
         VG/moR/m7bWsnlTsQqktAJL3eR50TV2VtIKeo/Gh/OUzMbu2nmwEVdj0djUVufzxUjge
         QWZONntPeemu2J8ytXy0jGuLVQ8ung5Yx4r9ffd8iOP0mOH6xWsef15rAqRihotspRRh
         0CLQ==
X-Forwarded-Encrypted: i=1; AL+hErHiUCZ7sd4jppkWAII3+2Zeb/wM9EdoivC6fnEnQ/EDBBBcAlF0mg4o4KVb1UMIYWadz3FSWjA=@vger.kernel.org
X-Gm-Message-State: APuU4Z90uj398CP8jDpH2U78wIMR+BCDj4ZWEJeZ6BbLde57eWsBVj0o
	lLo/p37zjxsPlC5QkUha+yIaai+gV4rphWCA3NOjJsXQBQZsFxk6qCadTAbYJTO3jJ31xf44Vp3
	T+9/cFBsw5A==
X-Received: from qkbee5.prod.google.com ([2002:a05:620a:8005:b0:94c:a7ce:1831])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:710d:b0:949:6530:816f
 with SMTP id af79cd13be357-94b003b3175mr1666840185a.42.1797303181359; Mon, 14
 Dec 2026 18:53:01 -0800 (PST)
Date: Mon, 14 Dec 2026 21:53:00 -0500
In-Reply-To: <179686952268.3148.16284832476043913256@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208022214.15031-1-18983559317@163.com> <179686952268.3148.16284832476043913256@kernel.org>
Message-ID: <willemb.20d2d505753c4@google.com>
Subject: Re: [PATCH net-next v2] net: qualcomm: rmnet: wait for RCU grace
 period before relinking endpoint
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, 18983559317@163.com
Cc: subash.a.kasiviswanathan@oss.qualcomm.com, 
	sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] The commit message describes reader-visible defects that this
>   data structure cannot produce, and the patch carries a Fixes: tag that=
=E2=80=A6
> - [Low] rmnet_changelink() now calls a plain synchronize_rcu() while
>   holding the RTNL mutex.
>=20
> --
>=20
> net: qualcomm: rmnet: wait for RCU grace period before relinking endpoint
>=20
> This patch adds a synchronize_rcu() call to rmnet_changelink(). The call
> sits between removing the endpoint from its old muxed_ep[] bucket and
> adding it back to the new one. The stated goal is to keep concurrent
> rmnet_get_endpoint() readers from following the relinked node into the
> new bucket.
>=20
> > Re-inserting a live RCU list node in place violates RCU traversal rules=
:
> > concurrent readers in rmnet_get_endpoint() walking the old bucket via
> > hlist_for_each_entry_rcu() can follow the overwritten ep->hlnode.next
> > pointer into the new bucket and miss subsequent endpoints in the old
> > bucket, as well as observe the updated ep->mux_id while still traversin=
g
> > the old bucket.
>=20
> [ ... ]
>=20
> > Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags fo=
r existing devices")
>=20
> [Severity: Medium]
> Can this sequence happen, given how muxed_ep[] is filled?
>=20
> port->muxed_ep[] is indexed directly by mux_id. Duplicate IDs are
> rejected under RTNL, both when the device is created and in changelink:
>=20
> drivers/net/ethernet/qualcomm/rmnet/rmnet_vnd.c:rmnet_vnd_newlink() {
>     ...
> 	if (rmnet_get_endpoint(port, id)) {
> 		NL_SET_ERR_MSG_MOD(extack, "MUX ID already exists");
> 		return -EBUSY;
> 	}
>     ...
> }
>=20
> drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c:rmnet_changelink() {
>     ...
> 			if (rmnet_get_endpoint(port, mux_id)) {
> 				NL_SET_ERR_MSG_MOD(extack,
> 						   "MUX ID already exists");
> 				return -EINVAL;
> 			}
>     ...
> }
>=20
> So each bucket holds at most one endpoint, and the destination bucket is
> always empty when the move happens. That means:
>=20
> - The old bucket has no later endpoints that a reader could miss.
>=20
> - hlist_add_head_rcu() sets ep->hlnode.next to the first entry of the
>   empty bucket, which is NULL. That is the value it already had, so a
>   reader still on the old bucket stops at NULL and never walks into the
>   new bucket.
>=20
> - A reader that sees the new mux_id fails this check in
>   rmnet_get_endpoint() and returns NULL:
>=20
> 	hlist_for_each_entry_rcu(ep, &port->muxed_ep[mux_id], hlnode,
> 				 lockdep_rtnl_is_held()) {
> 		if (READ_ONCE(ep->mux_id) =3D=3D mux_id)
> 			return ep;
> 	}
>=20
>   That is the same result it gets once hlist_del_init_rcu() has
>   completed. A reader that sees the old mux_id gets an ordinary stale RCU
>   result, with or without this patch.
>=20
> - Readers of the new bucket can only find ep after the
>   rcu_assign_pointer() inside hlist_add_head_rcu(). That store is ordered
>   after WRITE_ONCE(ep->mux_id).
>=20
> If the added grace period changes nothing a reader can observe, could the
> commit message describe the change as hardening against re-adding a live
> RCU node, and not as a concrete bug? As written, the Fixes: tag would
> send it to stable kernels as a bug fix.

Since this cannot happen, let's leave as is.


