Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782509;
	b=ylbJ2zdhqFcB4pPtHUHj68SjAE60mD9bFRitFPsnaXZWEGXfPNWJWcanI5K2p0uzP1KN
	 077U9CGqz5QemjwKf7MtDS+UDkya39VKvhM8eceLlfH12lD6AiRQE4kAXhKAKzMR0jMvc
	 xY3CAVchuuUWm/lAaQV1D4v3kQn59rw1E6Jg8ATOdearjFn1SxRrWnZNFmBBLN0zzN9G0
	 61nvBceUpTwpSl9u+/K4QOpKrALQBqFP5VMF8lPW1rwW+1H/slAoTqx/ePRJlgIiwgsUi
	 yi9xbEm3ftowo7wwsQByAn0hmNNMp6/YSn0mIwoJpIt4uUstM3M3gy+o6PKKJNvCW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=9j+j2rD3+UVTd+CHcn/T6tVKboVAeptHR9qdCSJvHoA=;
	b=RBNcylPLZ009zs4eplm+lJozQVhQCN0GoEiv6waXiJl0SLuhopj09FE7K1kfqSswjLWc
	 /BDn4Wg2AgpwWZtfMctR50xrQb5E0NL4YDkgR+CoMdFzfmYpRU8Jd8Dy8ZmFlxCTAHc43
	 WLAH+Eyxxp5RcFHTUqiBrQOeo8+rx7baRdp1dSDdtZYBKUlHK2k+qjphqWe6hNIkUQLqU
	 Z/09PkGGAOQWd+IuSRaM2j8y/PaXuZWe4s/FKUDXUk+UmGEe2rCP5gA0w8UI9QRmf21DJ
	 9Aw1siOQyRE9IWW9h03ZRm50jaII3hci+zZfRd4Vs3p5aywWMj0YhRbere7nvyJ44NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lV6UqKxU;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2D1606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED2D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lV6UqKxU
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f3fd180b58so3768535ad.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782508; x=1797387308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9j+j2rD3+UVTd+CHcn/T6tVKboVAeptHR9qdCSJvHoA=;
        b=lV6UqKxUUXio0rIo5Di0f/+DlKWXdQJ5pD4dDUrHUF75rb/bYw5YUKpsG5/kcq3AxJ
         PPVZwM9ZKP7d0CYR+0TxSFOZVfXOQzxj5l65tb/frjjWvGT04wXwCVOxEmjLxuNzRFuS
         kHKy6JkxHakY+NAuiG3qlLN3rQOQr5oC6tcXmq8ePaamhfqJfEg1onkoI5sg8RgETm8g
         ikQQjBjBUz3+QMP8xPlHSjF7CWCAGgPe6FR8DJFebB/f0RhUfEXTNDxoVXmHGEHTPvZE
         3MnsynrHCucq37LX0od+JWoUUkU7d956/WGuH0sYSo9gaFmIBQhKDsPYJ40T7YgT7WWr
         LVnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782508; x=1797387308;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9j+j2rD3+UVTd+CHcn/T6tVKboVAeptHR9qdCSJvHoA=;
        b=nnyj2VDHGKGnQjNPNLV7ftVpw964C14DRExpfz6pKV8yPQaxTDR4uo+yla6Ohd3khg
         2KQD0en11vbbTVdLACZz4mYC8CJo+JtVXGzxlPS4bo/7j3tz2BGA482j5P0QMFboEeiG
         U8ipsPKW2UMVU9Qcxslzz3TJIG4QxPeM8A4LRSGn0J9KF/rLtDQjuFI3IDiiA/RXsRMx
         0m3Vq+h4vXT1Dw4Npkds2zKEZ8JKqfL8BVNCT4OcImipHJRMKNR5BONFrosGzJhlUzBN
         JL2MzqMfPP0cOdPtrtti+Lf5iWEIyZbafwKfVwXDvW+lJwRvMCVtoNEH0gRLIVNQ8IDK
         thBQ==
X-Forwarded-Encrypted: i=1; AL+hErHJNhSnvUIwQIVtMUc+ruyzwfqKolQKZdm1GK8JzC6Qhcjg8cXOE1WsxHUOFn4dEefBCHqCgUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JWb4G6IuHJjGx05GRFcJPsaMZEYbuuFZiywNSTrHwY79BwFVv
	ipvZroHV9u+nbcpAGe+oL6zZxWy8j4ZK+5s2X76LeGy5tUr147iRI8QnSDgGMJlResw62jnGRId
	tC0EppQ==
X-Received: from plbka15.prod.google.com ([2002:a17:903:334f:b0:2ef:e05b:2c56])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1984:b0:2e6:1c21:158d
 with SMTP id d9443c01a7336-2f42c53b47emr13408815ad.50.1796782508063; Tue, 08
 Dec 2026 18:15:08 -0800 (PST)
Date: Wed, 9 Dec 2026 11:15:07 +0900
In-Reply-To: <179670353297.3148.14292862924422584427@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207031505.1813000-10-kuniyu@google.com> <179670353297.3148.14292862924422584427@kernel.org>
Message-ID: <axi5bTz-Eypl9ngM@google.com>
Subject: Re: [PATCH v2 net-next 09/10] selftest: packetdrill: Add tests for
 Generic PLB.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 08 Dec 2026 04:18:52 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>=20
> Low priority / nit picks for your consideration:
>=20
> - [Low] Part A of tcp_plb_loss_tlp.pkt does not test the path its comment
>   names.
> - [Low] tcp_plb_loss_rate.pkt claims to verify that the delivery-rate
>   drop causes the rehash, but its assertion would also pass about half=E2=
=80=A6
>=20
> --
>=20
> selftest: packetdrill: Add tests for Generic PLB.
>=20
> This adds three packetdrill tests for Generic PLB. The first checks that =
a
> sharp delivery-rate drop causes a rehash, and the second checks that PLB
> is suspended after an RTO. The third checks that a spurious TLP does not
> rehash but a real TLP loss does.
>=20
> > diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.=
pkt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
> > new file mode 100644
> > index 0000000000000..3b32807a528f5
> > --- /dev/null
> > +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_rate.pkt
>=20
> [ ... ]
>=20
> > +`./defaults.sh
> > +sysctl -q net.ipv4.tcp_early_retrans=3D0
> > +sysctl -q net.ipv4.tcp_plb_loss_rehash_prob=3D255`
>=20
> [ ... ]
>=20
> > +// Lose 5501:5601.
> > +// 1st SACK at +.05 updates rate sample to 1 segment / 50ms with is_ap=
p_limited =3D 0.
> > +// 2nd SACK makes sacked_out =3D=3D 3 and enters Fast Recovery on the =
5th recovery.
> > + +.05 < . 1:1(0) ack 5501 win 320 <sack 5601:5701,nop,nop>
> > +   +0 < . 1:1(0) ack 5501 win 320 <sack 5601:5901,nop,nop>
> > +
> > +// Rate-drop on 5th recovery triggers rehash:
> > +// Fast retransmit has flowlabel 0x2 and tcpi_rehash =3D=3D 1.
> > +   +0 > (flowlabel 0x2) . 5501:5601(100) ack 1
> > +   +0 %{ assert tcpi_rehash =3D=3D 1, tcpi_rehash }%
>=20
> [Severity: Low]
> Does this assertion really show that the rate drop caused the rehash?
>=20
> With tcp_plb_loss_rehash_prob=3D255 and plb_rehash still 0 at the 5th
> recovery, tcp_plb_check_rehash_loss() in net/ipv4/tcp_plb.c computes:
>=20
> 	if (tp->plb_rehash < 2)
> 		floor =3D base_prob >> 1;
> 	else
> 		floor =3D base_prob >> 3;
>=20
> 	prob =3D max(rate_prob, floor);
> 	if (get_random_u32_below(255) >=3D prob)
> 		return;
>=20
> That makes floor 127, so the flow is rehashed with probability 127/255
> (about 50%) even when rate_prob is 0.
>=20
> If a regression left rate_prob at 0, this check would still pass in about
> half of the runs. Examples would be plb_max_rate never being updated in
> tcp_rate_gen(), a units mismatch between cur_rate and max_rate, or broken
> deficit math. A single CI run could easily miss that.
>=20
> The test also has no negative control, i.e. a 5th recovery without a shar=
p
> rate drop that keeps flowlabel 0x1. Without one, the test can't tell "rat=
e
> drop causes rehash" apart from "the recovery count threshold plus the
> floor causes rehash".
>=20
> Would it be possible to make the rate-driven outcome deterministic here?
> Adding a contrasting case would also help.

No, then the test would get flaky.


>=20
> > diff --git a/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.p=
kt b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
> > new file mode 100644
> > index 0000000000000..1de36dcfc13fc
> > --- /dev/null
> > +++ b/tools/testing/selftests/net/packetdrill/tcp_plb_loss_tlp.pkt
>=20
> [ ... ]
>=20
> > +// Part A: DSACK TLP (no actual loss) must NOT call tcp_plb_check_reha=
sh_loss().
> > +// cwnd =3D=3D 9. Write 9 + 2 =3D 11 segments (1100B) so Batch 2 (5501=
:5701, 200B)
> > +// is clocked out with is_app_limited =3D 0.
> > +   +0 write(4, ..., 1100) =3D 1100
> > +   +0 > (flowlabel 0x1) . 4601:5501(900) ack 1
> > + +.01 < . 1:1(0) ack 5501 win 320
> > +   +0 > (flowlabel 0x1) P. 5501:5701(200) ack 1
> > +
> > +// With packets_out =3D=3D 2 > 1 and srtt =3D=3D 10ms, TLP probe fires
> > +// at 2 * srtt + 2ms =3D 22ms:
> > ++.018~+.040 > (flowlabel 0x1) P. 5601:5701(100) ack 1
> > +
> > +// Wait +.05 (< 210ms RTO) and ACK 5601 (1 segment / ~72ms with is_app=
_limited =3D 0),
> > +// rearming RTO while keeping tlp_high_seq =3D=3D 5701.
> > + +.05 < . 1:1(0) ack 5601 win 320
> > +
> > +// Wait +.05 and receive DSACK. FLAG_DSACK_TLP skips tcp_plb_check_reh=
ash_loss(),
> > +// so plb_loss_recoveries stays 4 and no rehash occurs.
> > + +.05 < . 1:1(0) ack 5701 win 320 <sack 5601:5701,nop,nop>
> > +   +0 %{ assert tcpi_rehash =3D=3D 0, tcpi_rehash }%
>=20
> [Severity: Low]
> Is the FLAG_DSACK_TLP branch really what keeps this assertion from
> failing?
>=20
> The probe retransmits 5601:5701, so tlp_retrans is 1 and tlp_high_seq is
> 5701. The DSACK ACK here is ack 5701, which equals tlp_high_seq.
>=20
> In tcp_process_tlp_ack() in net/ipv4/tcp_input.c, only the after() branch
> calls into PLB:
>=20
> 	} else if (flag & FLAG_DSACK_TLP) {
> 		/* This DSACK means original and TLP probe arrived; no loss */
> 		tp->tlp_high_seq =3D 0;
> 	} else if (after(ack, tp->tlp_high_seq)) {
> 		...
> 		tcp_plb_check_rehash_loss(sk);
>=20
> Since after(5701, 5701) is false, tcp_plb_check_rehash_loss() can't be
> reached from this ACK whatever the FLAG_DSACK_TLP check does.
>=20
> If the FLAG_DSACK_TLP check were moved after the after() check, or
> dropped, the tcpi_rehash =3D=3D 0 assertion would still pass. Part B woul=
d
> catch a fully removed DSACK branch, because tlp_high_seq would not be
> cleared and no second probe would go out. It would not catch an ordering
> regression.
>=20
> The FLAG_DSACK_TLP branch only decides the outcome when the probe's DSACK
> arrives together with a cumulative ACK beyond tlp_high_seq. One way to
> cover that would be to send new data after the probe and then deliver a
> combined ACK such as ack 6001 <sack 5801:5901>.
>=20
> Should Part A cover that case? If not, the comment could be reworded so i=
t
> doesn't claim that FLAG_DSACK_TLP is what skips
> tcp_plb_check_rehash_loss() here.

I'll reword the comment.
