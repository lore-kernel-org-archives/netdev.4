Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092905;
	b=Alklm7hIRvnHCl++35/nP2WF2sSPfdOeMZefzToh+H9FMHaaJ3Ws3PYlkiHnschIT0uB
	 spYIU1grD/Gugh10jdjVgkYzkudpYs1rbWYZrxZG4qrASQSoFLzn3xjqBq9Reqf9CCQtI
	 nix5cTHDO95Kp2eMHDbf4kpcoh4spcQlJyJ+dKlkp6Yo9tbBhqZK3bTLv1Hc0Hb3dz/Tr
	 OFY3h7rozxfgBsHIYDqC+oqq7dimVm+jV+RSwGD1lX9r9MWykAHH2s9NVggcDxI7cFWnY
	 ifMPHB1IBJ1E+rGP0xaa1pfz2nggNzFJhrjXtmy6esdAIW0jmyArzlI2ZmjZsZp/w/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
	b=C9hSKJpoAhOmwYzFoCXMXRURpr+kJRe8JHBUH82y73FsavtjiUXMMDEZZuHbD2nF3X/c
	 bOjWHPtNqTE0mVdPfHZx5IuZe6OYuAva9NadZHYBRufP7D2RdCfFyBcfitCthhhFa47vZ
	 2DRDjpftWeiTTcXgEREZgHCGh49sm3HtVkcdtjc7NkT7OL/vgnVjLA51A11to8kufKM0I
	 Q+i4BaxPFnr7dVJb8E09bXDPpEssW7pHtXAuia9jhQU3xCqwpn3z3o49489z7l08Ydzdv
	 zP7ffTiNv26THFdOvHi0X3gIoI+o1UUh37yk6DgXwiLz2B95sngoOozDr/mnImWZWLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ju0W/nXH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA39F606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 02:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA39F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ju0W/nXH
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5176952b3a.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:41:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796092904; cv=none;
        d=google.com; s=arc-20260327;
        b=aYEjBbCPF0S6Z1Ob+1Tx/UCrtRX2LyJX0pvjohxJke+kFswNfjYsXvlCOyELcApPt9
         qG2yo93fE3dowTFzs8K2zEWXtHjB/IsxP+W4qG1VlAGJ533fonMkAnrVBnJsT86lAcm/
         jBY4GZ9UartLbmOMqG742bqY0MpvnqAUziwKHuHsre+DD+xGtNeBTSvIowjOjiHSQCf4
         zB1cb0DaKwjirf2W9Il8BQjGr2fkUKoCEBYUQZpRSwF9KJdrhu1WI9Iq/Chz0yOcSF4V
         OEX95HUmHPmx1r+OOud7Vi3/XJ6LD9GfP4yD95HReBmn1koKvfp95AAwUUf8CxrkcxnF
         19zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        fh=UCKgWGp8K05bbbcBvOhFNvanJiPQt9Yz09XlQFCzUb0=;
        b=O0Le8osj5UuiUktGdQUGnPfB5wTuNzo3yAXoquXUoB4WAB5d7pn6jvVFxVNlG5wsnX
         Y5Dq31mOLaOeYQ4NzYO25gLYHPKJHK2ECrtlHZCef60Og/D7CFEi+V4MVmprqXrrHJta
         q+GgsIP89hQSe4jid8JJfE4Yn8zPTdSqcJACPuTX+KsL60Gt/fw6X2kALZW2XgYFb4Em
         z4i6UQBGPuzsAuR8M7OlnCrGv7LjHYO/iUs9McDghOyW5BljIZwZP6YTeKFh3tR6v9ho
         4INYy1aqBJp8YR06g2Qap/1e1gFYBxxQGgOAh8C9N3UObyskyW1E+E891nsTE6yZbEzc
         EuLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092904; x=1796697704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        b=ju0W/nXHp8c79rCwHQW+sY/YOkB07diVwR/i7ilzX43ijo5fDMNkIGBffYXTWPUzl6
         uTo/OsbnhP0e0RkTKVnGbt1d8311cx2zqg7QQJd80QPzG82GOoYe6/j8LzrscJ8lBD7I
         TlEKxHNQIhKlNxgB2h8e434Lw+tdEgXruvV/x9ppIRzQjQ05ISCuKlhv85MP3Opuk98T
         2pmdfgPGQma0xcpXmNmVqZFoTVO8SCWs5fojZ01F/Be+bke49P/6r9SChBB7QZ443z67
         tuIJ2wLb8VZnG6dnixDw3+FtKTbzC60qpb9XeYiJlPd6s8bmNUKF5b+5Nk74g0Z7Yuct
         PO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092904; x=1796697704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=or4Nfa6aP/IxpUA71n8eOhQwTrVm/Hvz7/ZY7srVPdc=;
        b=TqZrPUy6DAVI69i2fgx6xtZO90MyI+kWJv62c60Fjc9XSHIereFR6YY3GaeiEBXyJx
         /zDpKimzgj/M0PlmSVR30PxWjK6mig/BssG8ftY7g5iDif3foxXwnQ1Kvv9GE/QIXf2J
         yjnA3gcjSEcL4XEY7LdKuCMUS0Sc1kMZLx/HILfb0MBVcQdMOOUKHzIb4w7sW+39u7SL
         1GTMlv31qF2PjFFxLDQgcb+Yftw932QS5PNs/Zq4H1cqk2XqjtuXEsQS00vRExiHtA0Z
         HqXxO6fKn07t/2B5+hsskg/bt/vrn7jbij0rPXXQfdwvbx98zxD+AUFwlf3Y+pcR5Veu
         YoPA==
X-Gm-Message-State: APuU4Z/KyXSB92R27cEB8+KIZlArs6ROSoyceuVOyiE53S1/0muKhP16
	vsX3ujsJvHytNz/oycSzvb/op72GISGaPxrkUJT7Ec1F74DUhKrrQyeAmU4sbjCfCx1yPtTVZuh
	uuYxMnfo/XNetK/xc/kMMB6HUV2yGTMM=
X-Gm-Gg: AZFdTZcMopJQ1L4g8dUobLTM/hmem4sA+o4VLpXiXlFGAQ6iX0fiMF65KBbFKu1JYRW
	Dh7tKdoblZBIOvrfPwMwruuJuYi/GbbwvdGC3uHObpxHn6zDeu/iOHRSoxuUeSkbNiHt59qsDQm
	nWy1liY7OjEgEVzWcpfv+aEsWUc6gNmk4QnXzgeXmfZ2au3yk6HPotqYTNr+Uer1opv0hxxT7od
	Sv5qt/BjYxe1PFYqLzq4++7xXTRU7xFpdO6R/7eD+DyobgzD8BV+tZV3a2tQX9Tshp0GJuSnCPw
	xN+sl0EhVeHHpNX+EQG7MkNGSSvF3OHyHoDg/pMCLnvmst8QPeLhcEQOoU/jh42yieSXsxwb+Dt
	jKdDChtOAXFAVajGMBne7qu7F8+3AkZLCt6Cd2/N24WMbh9i9J/WmjpF7BDDs1FwkoG4vDncWMF
	z75Lbw8WRZyLroTTasxCzveX7pBOrfARu+qQ==
X-Received: by 2002:a05:6a00:84d:b0:8b6:1f6a:14e7 with SMTP id
 d2e1a72fcca58-8c7ddfaf873mr26082156b3a.31.1796092904095; Mon, 30 Nov 2026
 18:41:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <112afb6053d880d08bc768ecc72853357240ce29.1795789564.git.lucien.xin@gmail.com>
 <179587870513.3135.6948385293009459924@kernel.org>
In-Reply-To: <179587870513.3135.6948385293009459924@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 21:41:32 -0500
X-Gm-Features: Aa3M54pMCo26jRio77Hs7-GLgXCFPKwC6d5k9cBJLz4jlOLc87qMY7O5LuC0ESQ
Message-ID: <CADvbK_fWETanysPD2d2qPerkC=OS30STQj+Zj7tisMmxbvZEbA@mail.gmail.com>
Subject: Re: [PATCH net v3] sctp: unshare GSO skb frag_list members instead of linearizing
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, davem@davemloft.net, 
	kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	marcelo.leitner@gmail.com, Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 10:11=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch makes data buffers exclusive only for GSO skbs, but
>   the commit message's reason for doing so applies just as much to non-=
=E2=80=A6
> - [Medium] sctp: short GSO frag_list segment read in sctp_inq_pop() after
>   unshare
>
> --
>
> sctp: unshare GSO skb frag_list members instead of linearizing
>
> The patch stops linearizing SCTP GSO packets in sctp_rcv(). It adds
> sctp_gso_unshare(), which unclones the outer skb and takes exclusive
> ownership of each frag_list member, using pskb_copy() for shared members
> and skb_unclone() for the others. The stated goal is to keep data
> exclusive, so that sctp_sf_authenticate() can rewrite the HMAC digest in
> place without corrupting other readers.
>
> > diff --git a/net/sctp/input.c b/net/sctp/input.c
> > index 9494cfa51106c..89599fe4c2f1a 100644
> > --- a/net/sctp/input.c
> > +++ b/net/sctp/input.c
>
> [ ... ]
>
> > @@ -117,8 +153,14 @@ int sctp_rcv(struct sk_buff *skb)
> >        * it's better to just linearize it otherwise crc computing
> >        * takes longer.
> >        */
> > -     if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
> > -         !pskb_may_pull(skb, sizeof(struct sctphdr)))
> > +     if (!is_gso) {
> > +             if (skb_linearize(skb))
> > +                     goto discard_it;
> > +     } else if (sctp_gso_unshare(skb)) {
> > +             goto discard_it;
> > +     }
>
> [Severity: Medium]
> Can a trimmed trailing frag_list member end up being parsed as a
> chunk header with fewer than four valid bytes behind it?
>
> Both length checks in sctp_rcv() look only at the aggregate skb->len.
> One runs before the linearize/unshare step and the other after
> sk_filter(). Suppose ___pskb_trim() cuts a multi-segment GSO skb so
> that the last frag_list member keeps only 1 to 3 bytes. The total
> length still passes both checks, but that member cannot hold a struct
> sctp_chunkhdr.
>
> Before this patch, a cloned GSO skb in that state was linearized.
> sctp_inq_pop() only treats the remaining bytes as another chunk when
> chunk->chunk_end + sizeof(*ch) <=3D skb_tail_pointer(chunk->skb), so the
> short tail was ignored.
>
> Now the frag_list is kept. If the member was trimmed before
> sctp_gso_unshare() runs, pskb_copy() and skb_unclone() (through
> pskb_expand_head()) both allocate a new head and copy only up to the
> tail, which is p->len bytes. The bytes after that, up to
> sizeof(struct sctp_chunkhdr), are uninitialized.
>
> sctp_inq_pop() then moves on to that member with
> chunk->skb =3D chunk->skb->next and jumps to new_skb, which does:
>
>         ch =3D (struct sctp_chunkhdr *)chunk->skb->data;
>         ...
>         chunk->chunk_end =3D ((__u8 *)ch) + SCTP_PAD4(ntohs(ch->length));
>         skb_pull(chunk->skb, sizeof(*ch));
>
> Nothing checks chunk->skb->len against sizeof(*ch) first, so a few
> things follow:
>
> - ch->length is read from the uninitialized part of the new buffer,
>   which KMSAN would report.
>
> - skb_pull() returns NULL without advancing data.
>
> - If the chunk is then rejected for its length,
>   sctp_make_abort_violation() copies chunk->chunk_hdr->length into the
>   ABORT it sends. Two bytes of uninitialized heap go out on the wire,
>   and the association is torn down.
>
> Trimming a shared or cloned GSO skb before sctp_rcv() needs
> CAP_NET_ADMIN in some namespace, for example tc, netfilter, or TEE
> combined with AF_PACKET.
>
> A socket filter attached with SO_ATTACH_FILTER can produce the same
> short member from sk_filter(). That happens after sctp_gso_unshare(),
> so the bytes past the tail are stale rather than uninitialized. The
> header read past the member's len is still there in that case.
>
> Should sctp_gso_unshare() drop a GSO skb whose frag_list members are
> shorter than sizeof(struct sctp_chunkhdr)? Or should sctp_inq_pop()
> check chunk->skb->len at new_skb and discard that segment? The second
> option would also cover a trim done by sk_filter() after the unshare.
>
I didn't expect BPF to change the SCTP GSO skb structure.

The similar issue is also reported on:

https://lore.kernel.org/netdev/20261130022102.31794-1-zhaoxinyuan24@mails.u=
cas.ac.cn/

I may drop a SCTP GSO skb if it ever pulled some data from the frag_list.

> [Severity: Medium]
> Can the non-GSO path still write into a shared data buffer? The commit
> message gives this reason for the change:
>
>   "Data exclusivity matters because sctp_sf_authenticate() zeroes the
>   digest and writes the computed HMAC in place; shared data would corrupt
>   AF_PACKET readers or let a crafted packet pass AUTH on a second copy."
>
> On the !is_gso branch, only skb_linearize() runs. It returns 0 right away
> when !skb_is_nonlinear(skb). A cloned linear skb (dataref > 1) therefore
> reaches the AUTH handling still sharing its data with the other clone.
>
> Later, in sctp_sf_authenticate() in net/sctp/sm_statefuns.c:
>
>         memset(digest, 0, sig_len);
>
>         if (sctp_auth_calculate_hmac(asoc, chunk->skb,
>                                      (struct sctp_auth_chunk *)chunk->chu=
nk_hdr,
>                                      sh_key, GFP_ATOMIC)) {
>
> sctp_auth_calculate_hmac() in net/sctp/auth.c then writes the computed
> HMAC to digest =3D (u8 *)(&auth->auth_hdr + 1). Both writes go into the
> shared data area.
>
> This state looks common on ingress. With an AF_PACKET tap active:
>
> __netif_receive_skb_core()->deliver_skb()  (refcount_inc(&skb->users))
> packet_rcv()  (skb_shared(skb), so it queues skb_clone(skb))
> ip_rcv()->...->sctp_rcv()  (original arrives with cloned=3D1)
>
> A tc mirred mirror produces the same state through skb_clone().
>
> In that case, the AF_PACKET reader would see the digest field zeroed or
> replaced by the HMAC the receiver computed. If two clones of a forged
> packet reach the same association, the first fails AUTH but leaves a vali=
d
> HMAC in the shared data, and the second one could pass.
>
> The non-GSO behaviour existed before this patch. Since the commit message
> gives this exact hazard as its reason, should the non-GSO branch also cal=
l
> skb_unclone(), or something equivalent, before AUTH can write in place?
>
A legit one, although it's a pre-existing issue for non-GSO packets.

I will address it together in the next post by moving skb_unclone() to
sctp_rcv().

Thanks.

pw-bot: cr
