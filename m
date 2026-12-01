Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164121;
	b=FsLQk3GRn7uGRihWvLtV8R/B1Kyacu0EXh+jgYmcwlpc2RlByIdfaD5fHlbbBdEjh+MY
	 xgSv05CxNdXWOTIBOQk3kBZ/JudP8e1hPTLhspHFZyQ9jeB5JSmXhkoew0zjQnHRFc10E
	 ZIppwNn/NVHbRMcA64jZjVigdZVOe22FfA0rijpVJd88eLasWj2RXZnr9KPkqiLBx0shb
	 /XZGof5yqjPeVCiT9ECzDEMyre5Sz2HhASuEg9reoKdQdLU+9dfs/H3dqIIbR6yBxNT5s
	 VJ7r5zEUEIk4DHLmEUqUKB8h0PWJGX/pAt6W82KhHTiLe0bs5M6NuhbUPTliZ45ubcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
	b=EQxXjmImEjKO+hzbghbHaWudUiv8jP/xKJLQ1Ta8b2H/e/Ef+PYugJ751K2AcxUmefAS
	 ksg+lwqlP+Qan8xhIyjTsocIO6g34Z73xP8OrUJaAgZolyTxnkWSpeZW1oFAtwodvuV5E
	 e+cIzheKMbZVnDZNn/BpAhErzkTYoRQ2smUt+ukxFxoaQVtQ2d6/Fgjk73W6oYt4tQQf1
	 U8tnElFZi9YXTTiV7h6hN890KCpJCx6xEQySKgMckaBkiWHVtVONIVyKht4Rr5tUpyVdu
	 SkZiYLHwDTcJFPiQZRPYUEOEsTHamFQsTl5kFfiYZo4dvNg/lVxvrZa+7S4ip2fHr+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF7C606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 22:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF7C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5560995a12.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 14:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164119; cv=none;
        d=google.com; s=arc-20260327;
        b=jH8SUri7TrqEGWx0VJsUsvKsox7ZoFiEqMXx9IMpCJ8KRYcslPRfkDC6m/RcWkb9HV
         VLkD04g9W+vLzvYnGETc45mYfnF4tzny5iDitNFTtT7maXG7Fd8Ta9P8z//70lQLiMKp
         R+HD7XunaKFBGD8U/6DEzbwBDIM9lMPTLrK/RnOtoDkGtEJM6ULQUCUnSzpdk8fD/lcx
         hADp3taGMj23VxTleXQnS/JmnSPMGyFQ78CDHS0ywGfmMjLn+vKAiwelUjGj98RyFkSj
         2sGtIHjN9F+S2g2xEy9kecMT1qCwjV0MizBHUib9UdqmPvA/CU9JGIW6j1wlfvRFDgfg
         aWjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        fh=XgKAMdi98L4ZRZHYoh8M/IjAKDA6KRgRf5IifPzK+2U=;
        b=ieMGKLduoJmxSEil3T+wRqW6foQo8nEFMTHWR+m3EPwd3mC8mbtzAof+hHmHNK+oZ0
         Xi2S0TaHb2S1rFZVhG8MmHvtk6gCigZVuWAq+89vNqc8a9gwqlfW5aTrFplN0cLD7TuM
         Ie323GgjesvrKEkpaJcb/sHgLgZVUq7jCCdPS32hXmsLTFpF7E0cYgLDn3P1X35TFvPC
         UJLB983YPsS8LZSS+slkjHQ7u7xzufDy6o18eeVnyl7XChDjyBA+D8ZOipC0GROy6u6L
         aCgps8qSOe5hV9H9PLr2SHDjok113+A1Gc+G7MSIiqQVHWkio8oQor546UAJ/8skcVdI
         MseA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164119; x=1796768919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=WFklkOmFEUfdF7t6e6bLZ0G41Wq1b+qzWpvjr8/i2HTUbhiSWlv+QINbeIqIuSV3/3
         DVfn9eYGOCOLOwxG40T7I2EdlrvYDapUH2um2gMl+Hp9y9sefsnwAyZDZdjLCplXI85x
         FtUbg9iekYXp5xQI1f2jnS+imMyz5PYnJSwe7YSsUnllFGVIM2lJ1oJ6DryGe28DjRd6
         Av1N0tJYWToXxoMFwBuy1XwjKma9/8+PLNws+GKe6W+BVos4TK/QdBZcSRhFDu/yYCPK
         CLK1yLRWx4pHiol0QmWYKOA2cpPP8DJMLftQJOS3vwUGijgDuVnmvvC4qnMkBO1ieRiA
         6l5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164119; x=1796768919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=ZplLb3VCrNI0pM50jjyGf0RV+S2TopBogvUb+qWzvgjKuJa+AyIRQfpHS5HHVT8j/m
         rCRRAXtEYYH94w5ByNVW2eBHWjrl9b/ip7PoqUMTw4k24F8b+eE5sF7Id6ayL5QXGPvU
         3Xh8t3LgvXt5pNaOh2bC9Pzd1jNOZy9CCSdgrxQ/y5aLnflA0rXvK2e5AKVS/RNS1q/T
         3Rg2wB9eGVR3s7n4f6AJwt3c/gw9k3hkrhtpyrisBg9teB9RMy3JcaWjriLVxPMAVANU
         BrAXyzEpZdhrkLBGIa9VzpW9Dk26htGz5q9/GkFrZEq/XyCHmV8Pfem4tENz4vQ3MGqE
         Hv8A==
X-Forwarded-Encrypted: i=1; AL+hErH6pw1G8DxiDx7CEhDfkh76X725LVXLjTp0jjRLHxayJnRRvH/OSZ4hA+dvT53d4aovliok+aQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZKLCwN5mXF2e9aOOmojA4M9JyETmf+nexHl1si89vfygi2Yy7
	+t1gwEXhCff1kOdXrSJK7zo+3yfnO2UhZOYveqiMG3Ltg0lGOBN8/jYyxLtQCe2SZmk9c0epy45
	mxF8M4/NihhqjlHb1xNZziUtSIE8P0iQ=
X-Gm-Gg: AZFdTZdwi+PA3IifaxrfZVXbGddUO4LqFNXVFTEB6fI6dTzb0WiUlIcssBIvzuk1H+H
	WEsTXcxX4vw/P+8pp5njlgIZxzYyktBhPEERggSilm4esfHRduYoCmV+x0wC8cX7MqQAq2rnxha
	5AL4fgMfh3VSL3rcp4k6ArGeNcRYVQDTGlAuOiklnlWwNL7DPi0IU51oGS2Sm3Oeg5aPJDOU9FW
	C3kD4rprN6uGwHYp1vV7aiLBMSGoslx3NrEe50k4CHehm4IZqf4AIbn1wCSMlj+NTX8baH8EWyh
	3zewQyS5VmwBLhloXC+N0xbXCc2s3g61SYDWK13zxaXjubtOvKs/a9eBHEhu+2p5nAoW1MEd2e+
	mvSMjsAtyAFsA26aa0qXlBitImG+tA9bz5Jx3dZmMkcoNCJklB8YN2EicJq7mMNZnbmr6xgDkww
	Y1uNwIaShlAMK8cTi1S+Si7ZHqyzVO+X4MnxE=
X-Received: by 2002:a05:6a20:b208:b0:408:3c1f:586b with SMTP id
 adf61e73a8af0-4083c1f5a97mr19157977637.68.1796164119401; Tue, 01 Dec 2026
 14:28:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127065017.2922776-1-bsdhenrymartin@gmail.com> <179585217768.3135.9630756221208198819@kernel.org>
In-Reply-To: <179585217768.3135.9630756221208198819@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:28:27 -0500
X-Gm-Features: Aa3M54qSawIB8XiaoSPQsufam4tGk2BonyPYaq5orWz05I5P0R1tZVZWcSM0eRY
Message-ID: <CADvbK_eeeRC7ufjsXE6KaabW71DkomZR6vG_-pkde0B-ptjikA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: don't count pending-deleted addresses as
 survivors on bindx del
To: netdev-bot+sashiko@kernel.org
Cc: bsdhenrymartin@gmail.com, marcelo.leitner@gmail.com, 
	vladislav.yasevich@hp.com, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch only partly closes the bug class it claims to fix.
> - [Medium] The patch sends a second delete into the keep-last branch of
>   sctp_send_asconf_del_ip() (net/sctp/socket.c:863-896) while the first=
=E2=80=A6
> - [Low] Two comments no longer match the patched code: - The header
>   comment of sctp_find_unmatch_addr() (net/sctp/bind_addr.c:429-431)=E2=
=80=A6
>
> --
>
> sctp: don't count pending-deleted addresses as survivors on bindx del
>
> This patch makes sctp_find_unmatch_addr() skip entries that are already
> marked SCTP_ADDR_DEL. Two bindx deletes in a row, with unacknowledged
> ASCONFs, should then no longer be able to empty the association's bind
> address list. When no undeleted survivor is left, the keep-last handling
> in sctp_send_asconf_del_ip() is used instead.
>
> > diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> > index 31737f144c7f0..e20006b9f12e4 100644
> > --- a/net/sctp/bind_addr.c
> > +++ b/net/sctp/bind_addr.c
> > @@ -445,6 +445,12 @@ union sctp_addr *sctp_find_unmatch_addr(struct sct=
p_bind_addr    *bp,
> >        * can't change.
> >        */
> >       list_for_each_entry(laddr, &bp->address_list, list) {
> > +             /* An address already being deleted cannot serve as the
> > +              * one remaining address.
> > +              */
> > +             if (laddr->state =3D=3D SCTP_ADDR_DEL)
> > +                     continue;
>
> [Severity: High]
> Can the SCTP_ADDR_DEL mark be overwritten while its delete is still
> queued?
>
> The new check relies only on laddr->state. However,
> sctp_asconf_param_success() sets the state back to SRC on a successful
> ADD_IP ack, without checking the current state:
>
> net/sctp/sm_make_chunk.c:sctp_asconf_param_success() {
>     ...
>         case SCTP_PARAM_ADD_IP:
>                 ...
>                 list_for_each_entry(saddr, &bp->address_list, list) {
>                         if (sctp_cmp_addr_exact(&saddr->a, &addr))
>                                 saddr->state =3D SCTP_ADDR_SRC;
>                 }
>     ...
> }
>
> Take an association whose list is only A(SRC). The endpoint also holds a
> third address D, which is needed to pass the endpoint-level check in
> sctp_bindx_rem(). The reproducer in the commit message needs the same
> thing.
>
>   bindx ADD B
>     B is SCTP_ADDR_NEW, ASCONF1 (ADD B) sent
>   bindx DEL B
>     sctp_find_unmatch_addr() returns A
>     ASCONF2 (DEL B) queued behind ASCONF1, B marked SCTP_ADDR_DEL
>   peer acks ASCONF1
>     sctp_asconf_param_success() sets B back to SCTP_ADDR_SRC
>     ASCONF2 sent, peer holds the ack
>   bindx DEL A
>     B is SRC, so the new check doesn't skip it; B returned as survivor
>     keep-last branch skipped, ASCONF3 (DEL A) queued, A marked DEL
>   peer acks ASCONF2 and ASCONF3
>     sctp_del_bind_addr() runs for B and A, asoc list is now empty
>
> sctp_sf_do_asconf_ack() matches acks by serial number only.
>
> The next bindx ADD then reaches sctp_send_asconf_add_ip(). It takes the
> first entry without checking whether the list is empty:
>
> net/sctp/socket.c:sctp_send_asconf_add_ip() {
>     ...
>                 bp =3D &asoc->base.bind_addr;
>                 p =3D bp->address_list.next;
>                 laddr =3D list_entry(p, struct sctp_sockaddr_entry, list)=
;
>                 chunk =3D sctp_make_asconf_update_ip(asoc, &laddr->a, add=
rs,
>     ...
> }
>
> Wouldn't this hit the same NULL af dereference in sctp_make_asconf(), and
> the same diag leak, that the commit message describes?
>
> Could pending deletes be tracked in a way the ADD-ack path can't reset?
> For example, sctp_asconf_param_success() could skip entries that are
> SCTP_ADDR_DEL. Or the survivor check could look at the queued and
> outstanding DEL params.
>

This looks a legit one and makes your fix incomplete,
please confirm and maybe fix it by adding the check:

                list_for_each_entry(saddr, &bp->address_list, list) {
-                       if (sctp_cmp_addr_exact(&saddr->a, &addr))
+                       if (sctp_cmp_addr_exact(&saddr->a, &addr) &&
+                           saddr->state !=3D SCTP_ADDR_DEL)
                                saddr->state =3D SCTP_ADDR_SRC;
                }

in sctp_asconf_param_success(), as suggested.

> [Severity: Medium]
> Is the keep-last branch really the same as the single-address case here?
>
> With this change, a second delete issued while the first DEL ASCONF is
> still outstanding goes into the keep-last branch of
> sctp_send_asconf_del_ip(), which does:
>
>                         asoc->src_out_of_asoc_ok =3D 1;
>                         stored =3D 1;
>                         goto skip_mkasconf;
>
> sctp_process_asconf_ack() clears that flag on any error-free ack, even if
> asconf_addr_del_pending is still set:
>
> net/sctp/sm_make_chunk.c:sctp_process_asconf_ack() {
>     ...
>         if (no_err && asoc->src_out_of_asoc_ok) {
>                 asoc->src_out_of_asoc_ok =3D 0;
>                 sctp_transport_immediate_rtx(asoc->peer.primary_path);
>         }
>     ...
> }
>
> Take an association with [A(SRC), B(SRC)]:
>
>   bindx DEL A
>     ASCONF(DEL A) sent, A marked DEL
>   bindx DEL B
>     patched sctp_find_unmatch_addr() skips A, returns NULL
>     keep-last: pending =3D B, src_out_of_asoc_ok =3D 1, B marked DEL
>   peer acks DEL A, delayed only by normal RTT
>     A removed, pending B kept (no match), src_out_of_asoc_ok cleared
>
> That leaves the association with [B(DEL)] and src_out_of_asoc_ok =3D=3D 0=
.
>
> sctp_v4_get_dst() then rejects every candidate source address, and the
> IPv6 version does the same:
>
>                         if (!laddr->valid || (laddr->state =3D=3D SCTP_AD=
DR_DEL) ||
>                             (laddr->state !=3D SCTP_ADDR_SRC &&
>                             !asoc->src_out_of_asoc_ok))
>                                 continue;
>
> sctp_packet_transmit() drops packets when tp->dst is NULL.
>
> Keep-last relies on a later bindx ADD C to recover, by sending
> ASCONF(ADD C, DEL B). That ASCONF doesn't look like it can be sent
> either:
>
>   - C is SCTP_ADDR_NEW, so it can't be a source address without
>     src_out_of_asoc_ok.
>   - The transport reset block in sctp_send_asconf_add_ip() runs only when
>     asoc->src_out_of_asoc_ok is set, so it is skipped.
>
> Can the association do anything other than stall until the
> retransmission limits abort it?
>
> The clear-on-any-ack logic is older than this patch. Still, the commit
> message's "same as it already does for a single-address delete" relies on
> it.

asoc->src_out_of_asoc_ok must not be cleared if there's still a del-pending
address. As there's no available src address, sctp_v4_get_dst() must use
the new adding addr, clearing asoc->src_out_of_asoc_ok will cause that
src addr (f) not to be used due to the check:

                        if (!laddr->valid || (laddr->state =3D=3D SCTP_ADDR=
_DEL) ||
                            (laddr->state !=3D SCTP_ADDR_SRC &&
                            !asoc->src_out_of_asoc_ok))
                                continue;

Please fix it by clearing it only when asoc->asconf_addr_del_pending is NUL=
L
in sctp_process_asconf_ack(), like:

-       if (no_err && asoc->src_out_of_asoc_ok) {
+       if (no_err && asoc->src_out_of_asoc_ok &&
+           !asoc->asconf_addr_del_pending) {
                asoc->src_out_of_asoc_ok =3D 0;
                sctp_transport_immediate_rtx(asoc->peer.primary_path);
        }

Thanks.

pw-bot: cr

> [Severity: Low]
> This isn't a bug, but the header comment of sctp_find_unmatch_addr() stil=
l
> says:
>
> /* Find the first address in the bind address list that is not present in
>  * the addrs packed array.
>  */
>
> With this change the function also skips SCTP_ADDR_DEL entries. It can
> return NULL even when an unmatched address exists.
>
> Should this comment be updated? The same applies to the "Find one address
> in the association's bind address list that is not in the packed array of
> addresses" comment in sctp_send_asconf_del_ip().
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127065017.2922776-1-bsdhenrymartin%40gmail.com
