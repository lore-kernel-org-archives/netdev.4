Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254482;
	b=4cagAQrpI3Cn3Gkztc8pkSBXGaCszjFp90WbGHaJBkVS4g3Php0ccFehsGP9ppQipQfc
	 jEiobHFHhpU/gjAOHrNv/qmKoJF5vwG3emFquDLgJEPoug/eTLLNVLzy08PdP25ps4Lpo
	 +XCR11aICC02YMgwADMOQ8xexAB3Pwg0hyA2SGpUSuFUCQGxCCp4aw4hCxsJ8TL6LzVgX
	 yv4GsBgtLTTuBqerSCDb2nkN4wGcXjHamRGfvU70lzLRPoWNt7WZPfkZsmOT/8OudbX2F
	 r3JbN1zKtuzr22S8ivg3o4OSaVj2xl2twQWe9NN8EQ9ZMRHmegb47Z2/EqekrJSC7sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HcskB0Qd4FBRV/nkYO/d/s51ZfQFfZpwxcdgjyT7G8U=;
	b=u+xNICKy3FOoRe6b63CXzHhNb7HaVQ90j6FmgWCVLwpJ4IZp1ooG8eDG2gGIejr2T3bd
	 9PtWIthQjppiNd7IHlfHF55THo7cPY6M4nPht47YI3HNzbZXWGevbHpbt1mgzg0IY0BWe
	 LhNb4PIVt1doCbcBi9EXRMmluUzSWe414cs4eMCgdzItiuyCD2x5X+FYZ7LYZSjTJv+oI
	 UikIHksynNTvz7XrR7ENv5zwQq6ybmhQzJkog8KdLVKVTw1XF5c1PU+Ry3N9FhEcq0POH
	 g+axyh7G3no1wQ5b9zDqT0Lo0dCo/OWGngSg2Q8pOf6P/alwPsnNuMnPy/rZUz4f0xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXiXwHXa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039CF606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 23:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXiXwHXa
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9271238c88.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 15:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254481; cv=none;
        d=google.com; s=arc-20260327;
        b=TO8/WAhT2qTwQxbPvfz0pmZK1OWjEUD8KFShKJiPzJLRRcqQYPs7VYc7r3W3pTUpwL
         XkEMj1h9Mw0h7pY9R+Qc51en22xfTgl2fARwgyQhRbhOBpwVlzrBwHBENtQCidxTrAUk
         YgMzHvXj4bwab2YbgN1LewKx+1Bh0tAR7pS2WEFr027TrjakK6li/rjhq0r0MBHWArRd
         Xl2RTNlLqK4wZg9neeiV6M3Gjns8PsTjKFEED9+wXYk058fuZ6AY8q1eBVVmiyIS71gu
         MADj7OzbpDpgBaAqntfwWmMwBUMpH03Pm779iO+pmDahzUG96otXqUWqvlGfcxbLOzfM
         IZ4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HcskB0Qd4FBRV/nkYO/d/s51ZfQFfZpwxcdgjyT7G8U=;
        fh=t8m66eExmoAeAJIGPzC76mYNdagzFAUrX/yQUbKOpno=;
        b=DHWPsKo3NrykThTOQPSouWdaWr/G8e2pw5Y5ibDBSgzo+ZVgLKrKkUuFdQfoMt9F66
         OjX1Pc+s1iLFuIjwzmB0snqrqxq4HtNz3X/rOkU0St9toKODTIJxqmk2U5rZs0ek1632
         qXdd0YmWpG/G9+frIakO3gOMbx4fNFQjEC0nmOu4y+hJDQiyfc8WRWs6vgrkwF9xb3/5
         h9gBnJEG5Mmubm8efOZVFHN0SHVTt0ezvDfdJ3JKI6ImKg9qb1cFGWsZ9xE3fjgtXIR8
         OYFNT4h9RujOeRa/NUCruHorgtGiAaIw0gSXq+ItLb9wHpb2L2I20mcOh+cccWtaJrpO
         yDJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796254481; x=1796859281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcskB0Qd4FBRV/nkYO/d/s51ZfQFfZpwxcdgjyT7G8U=;
        b=ZXiXwHXagaDVt7fQVePElcJUJK269D1zeW+QPHjDD2/Z/HdAr5wWTMiVfxYJv4lXa1
         4FvXkxXz9E8gWA1IJ/WTLj71vOvh9f6oi2it5E2wctqklZ0O+1VFEpaTQnKSw6eX/WLd
         iPkdgE+wBOIYa12sVS61hU3b38s/uuvxQW+nkywy5ZeqH9myyRllc7KqhBgn070tbAeb
         oSfx5dyiNQibzp4Ipx5vzawoX9hVCef8djkXItUcHRXiU4/Y3uxjRtjAmEo6Kh7arFkF
         OhXj7ji4BzjXREQpfGl/fTVU31eZ4xJf1pOCrjARjDbiUfGf/S9fdQkIThG8kGluzzGq
         /Mgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254481; x=1796859281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcskB0Qd4FBRV/nkYO/d/s51ZfQFfZpwxcdgjyT7G8U=;
        b=YrBgZukypU+6DSW2OCpg89Ol0xSzo1yyQgTgHbH/8PPcEzTTaWbxT1CKGkwWxcCQTN
         ezskr7biu/XD+A+w9pARgWfbnW1p1Lh7JxrZX2t4jysbThfxkH8pkKear2gKSK0q+k+E
         ICx5hzqJMH55dbq1gQhZqezgzFKyPlpeQR9ASw9ANh3vuXTfL08QUbfGut2tatofpbpY
         zAeiBFTdMBNxkgSlFGQjIsCx5Acpw268Sr4AWSJfNCt/Ag4L33hiSqe59DO2IOe4E8Q+
         hVPhXWTzKWu05TtblIRM09ItLrY44S1UN9Sc/LMcYcq8s97S9iRBN8TO9IzTjLuswqna
         DMkg==
X-Forwarded-Encrypted: i=1; AL+hErGwsOzolWNnZCJufy19aybOxPaA1EGyZar5qZ3s18oaSnAFCF+rWFrBG43Ti6ri0wa1tT+Gnpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ngZIWoywklgHakF50R9LFf74VZW5LKkiYgslKKldiskJmQ/qj
	bm1qpf4Lqox1ruSVD75Yz4QN+lvy0Vz/xTk6x8qslVe9+klmZ06oMpFxlpxc3Fb3ofyOjnbvlKV
	fTBzJbFVcPji4BTUULJTlAbizs0JLxiLjMFQXk5cn
X-Gm-Gg: AZFdTZcG3RRbFH3nTKRS3muHN7znntAjywWRpYhUzMFsrQw8ih32hZYxHG6sitKQdhy
	0Tgx3+L0Ux8VtQ4tuNjOjtY8UEKvZflYx3thHDLE8pwglnh3K1M4jTy/8zP9SkJUqW5esD5x2qd
	b6pyM61CNI88+fYgIqU4mCaIgM2OnOpELb4Wx2GKIW/zJr+/4Q2A/2tu4oUhMwVTJyuSQy96vwY
	P0UftiNVP+W4RzsVBdbw2T9Whm91BlHFcKVajFdRLB2UGep9IEpAufW6VQCuMQZH7SYoQYPlmOr
	geRNhzG83fJh3byICw4yubEVPc5WAhLZH56EkcPY4HUb94ieUvJIZR+ssL1VSHC80DOFHhFv+MI
	8sgOM+UjKnUZaUbqT9LR16su+ynimdXhyTPT7gRSEk50F0uiPjvSA2F6TtiYvt0z5TptIVt1AN6
	akWNyzYEA8BYcv2xpawolSv57Ho+MCGYeV54kZesHAPLJvdBez
X-Received: by 2002:a05:7022:45a7:b0:1b5:4eec:14e5 with SMTP id
 a92af1059eb24-1b55687f18fmr58446963c88.6.1796254479655; Wed, 02 Dec 2026
 15:34:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201104011.2286047-1-kuniyu@google.com> <179625133368.3146.16470207858099388766@kernel.org>
In-Reply-To: <179625133368.3146.16470207858099388766@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 2 Dec 2026 15:34:26 -0800
X-Gm-Features: Aa3M54rH3WrOI17oNVQBuzBjO4c4rDMBb0NyMt__R6qvV9VAdLpYILC5DpdGWnY
Message-ID: <CAAVpQUALtqop4xYv_mMP+k28nraNmbzvn23A8wg4tf+eeWFvxw@mail.gmail.com>
Subject: Re: [PATCH v1 net] tcp: Skip active TFO blackhole detection for
 passive sockets.
To: netdev-bot+sashiko@kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, davem@davemloft.net, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	ycheng@google.com, kuni1840@gmail.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:42=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch only partly achieves what its subject says, "Skip
>   active TFO blackhole detection for passive sockets".
>
> --
>
> tcp: Skip active TFO blackhole detection for passive sockets.
>
> This patch removes the tp->syn_data_acked term from the check in
> tcp_fastopen_active_detect_blackhole(). tcp_fastopen_add_skb() sets that
> bit on passive TFO children, so consecutive RTOs on a passive socket
> could pause active TFO for the whole netns.
>
> > diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
> > index 7f7eb3cc1c04c..61e57f21e4e41 100644
> > --- a/net/ipv4/tcp_fastopen.c
> > +++ b/net/ipv4/tcp_fastopen.c
> > @@ -685,7 +685,7 @@ void tcp_fastopen_active_detect_blackhole(struct so=
ck *sk, bool expired)
> >        * Fast Open globally after hitting the third consecutive timeout=
 or
> >        * exceeding the configured timeout limit.
> >        */
> > -     if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
> > +     if ((tp->syn_fastopen || tp->syn_data) &&
> >           (timeouts =3D=3D 2 || (timeouts < 2 && expired))) {
> >               tcp_fastopen_active_disable(sk);
> >               NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVEFA=
IL);
>
> [Severity: Medium]
> Can tp->syn_fastopen or tp->syn_data still be set on a passive socket
> here?
>
> The active side sets these bits in tcp_syn_options() and
> tcp_send_syn_data(). The only place either one gets cleared is the
> transmit error path in tcp_send_syn_data():
>
> net/ipv4/tcp_output.c:tcp_send_syn_data() {
>     ...
>         if (!err) {
>                 tp->syn_data =3D (fo->copied > 0);
>     ...
>         if (err)
>                 tp->syn_fastopen =3D 0;
>     ...
> }
>
> tcp_disconnect() only resets the other two bits:
>
> net/ipv4/tcp.c:tcp_disconnect() {
>     ...
>         tp->syn_data_acked =3D 0;
>         tp->syn_fastopen_child =3D 0;
>     ...
> }
>
> Consider a socket that does an active TFO connect (MSG_FASTOPEN or
> TCP_FASTOPEN_CONNECT), then connect(AF_UNSPEC), then listen().

The plan was to backport 8cc3aef0cb19, so we don't care about
these scenarios in stable as well.

I have a patch to clear syn_data in tcp_disconnect() but it's
net-next material.


> __inet_stream_connect() calls tcp_disconnect() and moves the socket back
> to SS_UNCONNECTED / TCP_CLOSE, so listen() is allowed. The new listener
> still has syn_fastopen and syn_data set.
>
> Every child of that listener gets a copy of those bits, because the
> whole tcp_sock is copied:
>
> tcp_create_openreq_child()
>   inet_csk_clone_lock()
>     sk_clone_lock()
>       sock_copy()
>
> tcp_create_openreq_child() does not clear syn_fastopen or syn_data.
> Suppose one of these children, TFO or not, hits its third consecutive
> RTO:
>
> tcp_write_timeout()
>   tcp_fastopen_active_detect_blackhole()
>     tcp_fastopen_active_disable()
>
> In that case the check above still passes. Active TFO is then paused for
> the whole netns when tcp_fastopen_blackhole_timeout_sec is non-zero, and
> TCPFastOpenActiveFail is incremented either way. This is the symptom the
> commit message describes.
>
> A reused active socket that later reconnects without TFO keeps the same
> stale bits, so it would be treated as a TFO connection in the same way.
>
> The syn_fastopen_child early return mentioned in the commit message would
> only cover the TFO children of such a listener. Would it make sense to
> also clear syn_fastopen and syn_data in tcp_disconnect(), or on the child
> in tcp_create_openreq_child()?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261201104011.2286047-1-kuniyu%40google.com
