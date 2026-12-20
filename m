Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797797473;
	b=Xynrgwobf7tIGi3OdsWO3FG3y7ITc9foE7QeXl/6XJLBI1fhQs0JywNcyPL2YlAPYfjk
	 G1OHEPA/gPKRACJiiH1qLmLJhMqreOy/XyNTHAloapddI3BBnrY9hTj/0KjsKe9Xz2x2K
	 tesWv9V/rShvzEARhUnTZTs3vElSgojEZuw+qrHweEL7lg5O6S718+ZRbPBfYOxdsd+YW
	 P+TB9q9bq+4yLWBb9s4iCQgN5G554tnYiFDPHC4ldm4fPlXHqoUYF+uQMw2Hi/pEIZc3+
	 RaSgc+vq5hpYM7vxMTTgN3DzXuvgyMFf729ct9xmaoiYnAXopdYq46/UdOOTNvWVuiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
	b=dmloxEMeFtRoo6Xip2JpDwfPyf0HOQPCemcWldeUjkjKbgg0kOQeUkal9l4pdAp/NS0g
	 zQkvzewVIX80I1ePNq9ryRuMFNXP3Jj3KwE6swJxvCC6ITRrTUVI7AqPlKRBGRwfXD2u6
	 cA3chx7uH4nnjrtWxW6xlveHsaeL/1VrDRMysDifIRwmd9EHz/ZeGgVG00iaxU63SZNCm
	 EnnQxySTiQpbsnpNEGbGUAoq8YGjf8oSH71BaozkLXM96GXwiFDTpbGv/4MROy3y5mUG6
	 4ScoXKfQmBYWUImCJuBD3Q7ZIGIpZIPSfxpXTNoF2emBLOU0olsGlLKkF9BAx29C5Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYbqLxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2C7606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 20:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYbqLxr
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2261671a91.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:11:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797797471; cv=none;
        d=google.com; s=arc-20260327;
        b=RNFphgJhO+lIiTqZNoXBwKqtcTTE1lik9sRpHsy1CzOhym3PBdCO43Tt86vHcU4I62
         QHHZnAPd9aCqbZacJ8hdLCz5UC4oHGw3+LBwGGqVhq9R/L2Iip+R3yvqWRW3QqQqHUEt
         1W19toDvw6Nt+QIkRf3mK5zSVGqYLFjKbol87zKWfOzS//hKhUBB/MhHR8qAkpq9BFlK
         h29tyC9AVJotAhTtszE9fr9LpLmiavBg7GFDWcCTm44I5duOKdPUjccXXMVKX16G/q4Y
         ENKGEcDUeXTf1ntj3riaYLl1DhAY5JroC1tYAhdf8EZhXYACXyV+2GIY5RhEMYWYOq+K
         ZKsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        fh=oRD9q4AjgdrWIAEf2IJQYMNHGspKkZN2pnh3+sddRN4=;
        b=Q+DRnYdVAgzgy1N1GPFLy3Q5CieglWr1y+zTpPfr98ITpfwz+kx+d+mfreNplhqEZ3
         Vz5sAapauxvj6YYi31RT9mBq8wYpn98vuNu2D7N51Lvu6V1PF4qkoJUOdfZAjYP0ZA/q
         IgiQHM99SEI5eDDUm60oKdwlO2sT8MmM0WpyZ+VHW3VUsyO9w1uJgA/iUqLt2PojnEAG
         uzSn12ngelC5wgifIUOOpkamBqdODzG81IyJPIEgN2euE2n5558tFKABSX9hwE0u4kZp
         X5ITe1FhQM4PcLtPORoqQFLyncvdgnBcjPKGZZ8g8g/2RWwI+ANfb2EOQmPQC5QibRME
         OZYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797797471; x=1798402271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        b=ZfYbqLxrEEIA4FX7wExFWzH95FnUAF26St3++57alY2bxQ1E2OR+RQW+ktxsWGfcyd
         ilD/J95ilgU5ZiWvfIrUYmHhSPPEkWdB18rYQGoz5zhjFejPbIntpChVAV6SrqzNd6QI
         tAKPeogpWPjh3JbSvdS+b8B5Au47E7Q+l+vALkNgywiBOmjr3BafIfqrJfOyC+gnNNHr
         In8FHVSqFajOoJlUKkRu81ILJA8Mrz+a/hr7iomNvV9BAy7qskZICeuGLaBskyTxv1gv
         ZxRBYW6LSu5Xjui1H9aKEbyHhZHgONQOHMCjeeIdhJQuv567DU+z5yhpE6K5LS8wtb8D
         5y5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797797471; x=1798402271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        b=JWzZ4T1bFk9KQKUUmRm1dqUXY+8vBWrrHmKJTjL/JnLfkEgILNuw5cz912zElf11bs
         igUePErHJH8Lar1m9TLhUTC8ur1P8ZbUTQh49s74Fg9sa1i37Gg/sqDE/Q1Fg+oWnwUG
         9N78M5Fpxrb1Q+PkoDxBEkyYTE+BvvXVBPfPiEQkp4A1Ojn5n0zfhySY9l8GxE0PWIvb
         62DtDW0iJszAMChimv/BG/xq0llr2ecTmf24yce895boRNpkcepIwf2NSCsc0SKSFDwG
         cvkaRGa6sgv7pUh1qtr8NTYPB4Nvnt8XbYKHJGjfwilFV6hAvGcC95BYSJTonFJR+pua
         hUwA==
X-Forwarded-Encrypted: i=1; AL+hErHQ/chPzzFMezpkJY3HFldNiCkkXcntEoGhP3WkYJE1ibkUZFlvt17eYtfCSeNN0cWITfUEsTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOU1hbT9Q9oRuyy4YqVGNHu24X6O3r6kBU8seBXKmSJMrYaDxQ
	VuuVwiFKFqPOMuImxGvlM08iTpXTmHJC9LK57/+T53oGEtg2DCBcfybHczXBzxSPbrX+CPm0Dcr
	4E5/28kClpwNbuX5wLD8nBjU64eTUZ9A=
X-Gm-Gg: AZFdTZfaQuT5aZ9R8CwLNWTNrZCuhZjhr6gqVguiHVr6a19s3D/jUjse+MwmGT1e/RC
	P+GhNJOui1QikoUn2Q3rlr6R3p9wHhY6ynXVoGxzH06UePlWtgOWHv0jeSgYIYXJMEuFbnqpADJ
	tw/O4cgnUjcyY3keuxnZrIdeth2J58sfEiZUx6CMlapXy30zVWY3DIAKFZq25PMvylw9G7zJXry
	4E+3rh5HeYHCApvTnLihQBoHnTSYi5HJX63/95jpDTRK07gY+d6oEb9Zk8CjYMvx5irjyrM5Ta4
	pGV2RVDrUvdccis4Mwwn0hqT9nJjzQaPYrlsEliEPD+bDV3gXlBn2OI7HaMjm7/g3X0YEU3a/jE
	KPdby7LE/9uiDxR9IB6yMZ6e8Cq0Y2IiYvFT/VnYQcdyfw0kbh4EoFCePLPPkczOaaPDLUSYsg/
	PEWqOwTJWXhC0fSDUn9plVbFCP0CuzOJyoIMO81sguEU7nMP3ryF28bOr1vw==
X-Received: by 2002:a17:90b:2704:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b9b6540e30mr3619106a91.3.1797797471067; Sun, 20 Dec 2026
 12:11:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
In-Reply-To: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 15:10:57 -0500
X-Gm-Features: Aa3M54r5xF9m3fXH3I8heBTP9kuSnoLSJ43tNVrDfEZ5elESiNLTw4WOsN3a3UU
Message-ID: <CADvbK_eOeYx7v9kTwuW=LBOA5WvCrypk1m0T7cY2NH5R_4wxDQ@mail.gmail.com>
Subject: Re: [PATCH net v3] sctp: preserve linked associations on send errors
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: marcelo.leitner@gmail.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:28=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotaslab=
s.com> wrote:
>
> An addressed send can create an implicit association and then drop
> the socket lock in sctp_wait_for_sndbuf(). Another sender can find
> the association through the transport hash and establish it. If the
> creating send times out, sctp_sendmsg() frees the association and
> the other sender loses its connection. Holding a reference keeps
> the object allocated but does not prevent this teardown.
>
> Check whether the association is linked to the endpoint instead of
> inferring this from the error code. On error, free a new association
> only if this socket still owns it, it is alive and its list node is
> empty.
>
> The association state alone is insufficient. If building INIT fails,
> the association can reach COOKIE_WAIT without being linked. Conversely,
> a linked association can return to CLOSED when T1-init expires.
>
> A single send that fails with -EFAULT after registration can now
> leave the association alive. If both sends wait for buffer space
> before registration, the creating send can still free the association
> and the other send can still fail with -ESRCH.
>
> On IPv4 loopback, the established association survived the creating
> send's timeout in six of six runs with the fix and none of six without
> it. The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
> and lockdep enabled.
>
> Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
> ---
> v3:
>   - Check endpoint list membership in sctp_sendmsg() in place of
>     the CLOSED test. Update the comment and put the two-waiter
>     limitation in the commit message.
>   - Sashiko flagged two regressions in v2. I reproduced both and
>     tested v3. After an oversized INIT failed with ENOMEM, rebinding
>     the port after close succeeded in 3/3 runs on v3 and 0/3 on v2.
>     With listen() during an interleaved handshake followed by T1-init
>     expiry, the next incoming connection succeeded in 3/3 runs on v3
>     and 0/3 on v2.
>
> v2:
>   - Limit the change to sctp_sendmsg() as suggested by Xin Long.
>
> v2: https://lore.kernel.org/netdev/20261215163547.1009512-1-ryosuke@ikota=
slabs.com/
> v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikota=
slabs.com/
>
> Codex helped identify the original race, implement the change and
> test it in local VMs. Codex, Claude and Gemini assisted with drafting
> based on the diff, review and test results.
>
>  net/sctp/socket.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/net/sctp/socket.c b/net/sctp/socket.c
> index e97eb78e2..c807c5b09 100644
> --- a/net/sctp/socket.c
> +++ b/net/sctp/socket.c
> @@ -2066,9 +2066,9 @@ static int sctp_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t msg_len)
>
>                         asoc =3D transport->asoc;
>                         new =3D true;
> -                       /* sctp_sendmsg_to_asoc() may release the socket =
lock,
> -                        * and the new asoc can be peeled off meanwhile. =
 Hold
> -                        * it, and free it on error only if sk still owns=
 it.
> +                       /* sctp_sendmsg_to_asoc() may drop the socket loc=
k.
> +                        * Hold the asoc across the call. Another sender =
may
> +                        * have added it to the endpoint in the meantime.
>                          */
>                         sctp_association_hold(asoc);
>                 }
> @@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t msg_len)
>         /* Send msg to the asoc */
>         err =3D sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo=
);
>         if (new) {
> -               if (err < 0 && err !=3D -ESRCH && asoc->base.sk =3D=3D sk=
)
> +               if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dea=
d &&
> +                   list_empty(&asoc->asocs))
>                         sctp_association_free(asoc);
>                 sctp_association_put(asoc);
>         }

Acked-by: Xin Long <lucien.xin@gmail.com>

Thank you!
