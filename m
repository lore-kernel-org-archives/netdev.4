Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796543;
	b=b+8drK7ltci+nLigvhEiZcc7mg0LeZyPXx0pA7v0q3S2tpuat48SQbQ6wANNg8KpyrAP
	 c+OsLth8fcwfo3f2vAeiDYHsNqSKaykrI7tc3M9PT8TA/K6NGsZNIA1zlbYskn9CEQesH
	 Xv4epLSDPFMlLD6wuqk3WQ3EHq9i53g7Vt9yLqExiqa/6/qicGPmd2vCw68J2aNUcv499
	 IE2Y/t7O2iMd/QiqkPIeEY52WNlt1yfAuA90gchSdGUeSAuX0NrRYVibYLR1veJlTkq8T
	 1iq5UEdCFf/TTJxpQJE9wwOZzgXFDYFS5apprnjPOesHju5nusKyurkpssj2tlJPb2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
	b=PlAWUOB1gpPKbtfvDRvwq7JwuUCrthPD7mBd11efve+yU6spwz/htWRye888yzdi4+ZE
	 n/+yVmvwFfg2G36OMF6r7UZOBcp9eei1DW+5fV8WmNbVNm2BUam70o+5tO3OIoGnX4q70
	 G+7+6foG9hSsYazEEWYsbySrTnpbdlTrZLdj8DR1qN5jto/yVVG/VRB+TJBeFtKzzeu2k
	 cED802SoYGSQvBhVR/ljRWxdDwu8cJjEEeeeZWxfuOluLJZRx2uHRCNFoMEX4f47u5Qol
	 vx3UtUyLv/m11nCMngrDcrVBhKyy26kdGJ5Ql2eZTVdMNDB0YwM3AZDJ/YUlpHXRZag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2gQjmJ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A8F606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2gQjmJ2
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1700248a91.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 11:55:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797796542; cv=none;
        d=google.com; s=arc-20260327;
        b=e8JpBIiUwNuoA9DUzM+i1wFXZ4WUzFjE0aT11PfoU8KyCWsSKpH7xHNDXt0uUIUj1E
         nsJQAXzanHQ2gwc4DAfKM2H8z5kjh8ngxuMVas9oIwRRkiI2auL4vw6rnCNolezBq1iK
         PwBWtD57fXfiSjTL4xVdE7lS45prDa4p2Y8D1+nqO3rbyFz8ptZK6vXj69Z8xSivqJ+T
         T+XDZAxE/6P2HNbn5fN3fApZGhe6ge2yklrkb+6DDsiDE6qX7YCaUVFxALTE9jVtMkw9
         gVaqUiwKLJPbUdQopFkl8fwqIHRSDrs/duOkBQmO9mOaRq9gWzDNi7O0ttSMIxjplRw+
         a0DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        fh=wrABgesoxhSeVNmOYppPW3cXqw0Cq/PvhiIPc2LvGxo=;
        b=EYgHmk67vEMKqdV4IestZ5WM5N/QI7OwVvKaD0/WV6HE+WGjdx7DfWGatuZKEuflkF
         /bdvpDk3kWGWHMii9N2hcmI0VLEy4e4/To8t9itJnP7jZB1MStnWzw8Wbb5aKXSAvJjI
         9DQdr0YC+IWjxs0d5djt2q5ogq9uNWjXLKnybQSUkTvYjr7rr/3e9jxFCODaTJJ6R3b2
         bOUnFazKKJ+fzxMuHczoOwBk3uX0K2Kn4+i4d/qTUAwd97/eVsozqk4C1DWllaKz/UsE
         yvIDqQ5OAsqFTrTAj7bSaGfp9CvgYHzZUOYBLT67Tn8r1MDfrZDaUgoJrwdM3eKSXvpq
         R0zA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797796542; x=1798401342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        b=Z2gQjmJ2N/5C9zY7e3Ytpl225cDekAKrOcqeJ0GVTlDWpcdnPdTaZ4jfS19WOgs76W
         zm+9XQoqNEChGyzTJcHu/IDjNcKP78f6Q0JMrTk+PObD3sJ6L6TrjI091S0io0Qq6/+G
         tAxM7jPH3Hh6dfDDPXGFiVnAsBEyZRfdf1Q1F91fYTheUNpI22NHYNrXhNkI9/hoZ9qg
         KqMyFxy+Y7W4AdqTzqCzZo3WBYEaMr2fyVfF8Cga57EBX3CqNtOeUl151Vu009fx5G5Y
         V+qxPywbgdeZjdydmR4+nVahXs4X4FGvx+aQxhabZ0trlgZRYk4M1CbHQGtgeLN891te
         nS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797796542; x=1798401342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        b=KQ0VgJQjzTq3TBA/6wuXOe0szBNAC3y9/PirchTvth7R16A75mY3TnC6Mg3FgGfNXM
         JXnS6EM+TkA8BAI15GX/84twtn/u1jJNwA95XYDQLWnPpAfLQeXw3qXE9wcHUaWiEoBG
         HG/iDYTfvRT8Agowd0sB0JLHZqHphXJZpRB3JHZ6m9zyHZKeUXwJk39dPNOv1uZ8hoZe
         D0iywkYcG4RENUgtauCeIezECfKQPw+/wlTDUDhKoRZuea8rkZLtipgkX4Hy+Xg45ppk
         Mm51o0jKlUCYu/U7yxFFosvNQP3CLtWx8mslBnbP0e87CAkhunRmnRlT6cNaZizcq0rr
         /8+A==
X-Forwarded-Encrypted: i=1; AL+hErF9jSPJloa2ZlLJCVfEPqUjQhli7ZiKl0VI+o+kz1Dmx1eyS72UlFhH7jVoc36bdfGmdemd/vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgmVyb5YD1vgI8LkUP4E2YiUL1p/Qxa96jaggrmWXfZdfWapdx
	Mbm2UAqTW7y3K6XwF0ipPSQsySFDnbPqQwzCbinX3XJ2/ohV3OuRU98ekYbwNxpw5Yn4F2G7ceN
	9X5zhOSfC4baQY9z5fQTEDSVQK6Mwa3Q=
X-Gm-Gg: AZFdTZdLMMppJZ7oYh/lD1iinD287lnrtup02iF5AFACLzZANedEunUWRPQEm6qfyvD
	zKDJZRWDsAAOgk+8HYElCTH140ah3a6WJqLC1+1hxS+XXNMuNJlvwV14fMQc1XPuHfzmecAJsqr
	to+BlN6myMsQ1Qhjm6JZA0Eqd5PlGfGgL4c+5T1w/4D2J1yMp+z+vfKY2Ia2jwSBGQ5MWyUTeOL
	ro9G6d5dgOGCExmnP6ad/CJ/c1npnd8SDRZzc+cfAGPOCWTHYdNHXM/+YAk2MbZ3mUjO4OiMP2i
	dcnFoDLUPa/wyo5NqoEgxt/dE6WFTIOO25IjzZd15V1o55QwKxmKxYin3V405opnlklyt4Ksbfi
	7drzSwr484nXTStRVKtTBhgFcMwty3gKae+NkPDe2TYxAx/W4SwjGrqFD1qx4Y7JPGT6zJQmrXv
	vrW5KXvEAEauGnZRLeYHjgUQwzdX25nbwM/jSzwnUPwGZXb5svCiMZXZFLow==
X-Received: by 2002:a17:90a:e7c8:b0:3ac:bc3d:6fe8 with SMTP id
 98e67ed59e1d1-3b9b3adaaa0mr3589558a91.34.1797796542349; Sun, 20 Dec 2026
 11:55:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217011328.103012-1-z2ad0nam@gmail.com>
In-Reply-To: <20261217011328.103012-1-z2ad0nam@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 14:55:29 -0500
X-Gm-Features: Aa3M54ojfXxG0H92QkQCo3WPDIrbJwrx9Yc-enGiPKTgx1YsDU5P6j6OoCUXQpA
Message-ID: <CADvbK_fOwLZCzqD0hEBqxqNw+4DFdv9opkcymPg5FrBnu93S1Q@mail.gmail.com>
Subject: Re: [PATCH net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:13=E2=80=AFPM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> A Stale Cookie ERROR received in COOKIE_ECHOED makes
> sctp_sf_do_5_2_6_stale() stop the T1-cookie timer and move the
> association back to COOKIE_WAIT. The timer is stopped with
> timer_delete(), which does not wait for a callback that is already
> running. If the timer has expired on another CPU and
> sctp_generate_timeout_event() is waiting for the socket lock held by
> the receive path, it gets the lock after the state change and runs the
> state machine with SCTP_EVENT_TIMEOUT_T1_COOKIE in COOKIE_WAIT. The
> state table has sctp_sf_bug() for that pair, so sctp_do_sm() calls
> BUG() in timer softirq context:
>
>   sctp: bug in state 1, event_type 2, event_id 1
>   kernel BUG at net/sctp/sm_sideeffect.c:1260!
>
> Apart from the unused TIMEOUT_NONE row, this is the only sctp_sf_bug()
> entry left in the timeout table. A late T1-cookie timer is already
> ignored in CLOSED and in every state after COOKIE_ECHOED, and a late
> T1-init timer is ignored in COOKIE_ECHOED. Ignore a late T1-cookie
> timer in COOKIE_WAIT as well.
>
> This was found with the help of an AI coding assistant. I reproduced
> the BUG() on unmodified x86_64 kernels in QEMU, with a reproducer that
> I can share privately. With this patch applied the reproducer no
> longer triggers it.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
>  net/sctp/sm_statetable.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statetable.c b/net/sctp/sm_statetable.c
> index 1816a4410..618b46274 100644
> --- a/net/sctp/sm_statetable.c
> +++ b/net/sctp/sm_statetable.c
> @@ -781,7 +781,7 @@ other_event_table[SCTP_NUM_OTHER_TYPES][SCTP_STATE_NU=
M_STATES] =3D {
>         /* SCTP_STATE_CLOSED */ \
>         TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
>         /* SCTP_STATE_COOKIE_WAIT */ \
> -       TYPE_SCTP_FUNC(sctp_sf_bug), \
> +       TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
>         /* SCTP_STATE_COOKIE_ECHOED */ \
>         TYPE_SCTP_FUNC(sctp_sf_t1_cookie_timer_expire), \
>         /* SCTP_STATE_ESTABLISHED */ \
> --
> 2.47.3
>

Acked-by: Xin Long <lucien.xin@gmail.com>
