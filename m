Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747953;
	b=e2RBnMT7FdwJ5mxP88ZzEtuNwl9ZpC4878yQw5PxcLeePRpfDk4Rn2gvEaqABvjifkWw
	 LPVMCqEq5RBdLNjDi7+TX/GFVJgyD4e2zR2pugzZNqPPs/QeuegxbUWivFNM4Wpy7p/hC
	 l7ZiQgS0GeQ6TM9RErh1bdOyp0PoHiVqL4U7t4y2nv/WLayoGN74mIwzqqIgyEolXqef3
	 PeEWcFzrNH5acHjdeLYohOLLxa3P59NqiThWjwOZJg/GS/DMXuKpF46waLQUvvbjzlYzz
	 4kxEQWM2z4u89kJdafs/XD2VEBNLvwxahUdqY5uBKJZGFm5V4c4gYLkiwCWOorjvtvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
	b=QUfJKBeWs5T6Hg5tpk+tU+wZXKYwUPAPMci+FR11MN2UmBBXA7yb1hBpAB+7XY5a4i0S
	 E4L3eDr5ANW9k8AC0SKiyDq+f+pSTkl0OET0v/ZB0JiOMudjvz7QHmrCKiqZV/yXXw4uH
	 lKXscSnRID49FzrkASNmTsjeds1lUQ1QsJ7X7wAU/Y5Z/Wzu9VgZdNDvOxp1x0Tyk8p53
	 fGCJzSkVuFHCt+Zc9GqSwLm35XAxpJ8zWviIWVrDJ3yPcEj9+dPFq3eTuaWX3lnzRVL2y
	 tslRRPBx3fEFgkEOVmPlkv0aMQUknwvZCRcVMJasKl+Q2vCMlMlfOwHS5A9OkOD0CZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD7E+rCb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCA5606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD7E+rCb
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce13249fff8so602661a12.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:39:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747951; cv=none;
        d=google.com; s=arc-20260327;
        b=D6zp7E2kRkR9kb8hj52fgyJDbHL857kpZgyQUPu4QLSJpht6Ig8rS63XK5qom5SVO1
         glq2GFDYu7CBmwAcZjcIcNxr6C9G3TpTewYikICBOmHE7NRdpW2Z7bR+1D3OZ8WXl3I0
         F/5OLYtpaB3mYG/VzQr9hpZqZYf059u62Cizln8qfsGh+wkN3aEXHIhjHxGi/YbQvI59
         eVoRhMHAmya0M0qacLjl28DJMCeGx+dnAJI9+cqhz4ggoqAdi6am7NRfYXLHSLLtExdP
         w/qympwJ2MDHdnZLYQXrmEgC88yMZutyJ0+KjlJtxbCfqUExCja+HRkk373QBRNAfAUa
         xQPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        fh=Oukpw9nahpR1+Lk5UDUda1HZvND9+ZoOrwxdvwwJ9ME=;
        b=kgaBpixVq66CBltlXZvpiohJuaMZsnUkdeaFAKGMDGHGWlkPKMB0G56gC6i3cKtnv6
         /4CKYHlPEOgCGCYyEeI6f41Ey90OFkRfJGq00FR/2ZgIsoYNhSaFqxldvRQq3i3sqeWO
         jImpiJ0VBSWGDDmakGWc0GPucQICculktkaUEfdGbNgZDABg2p41/nkXCKAmwMWrdYIB
         /LxDaqCR41ZqoCq3na7zwZtfNLSx2d0ZytBaeJj7u2UNJUjXtORrS5o5GIlNlb0JkHCO
         ngP4TTAWKYKNySTV6r7t4xVD5Rz1+EVEcOAwEb+lYsYzzcePYCWgWaGh3UjP693DEg9O
         Jc3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747951; x=1797352751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        b=uD7E+rCbhrtvITPPxrtg18d4dWuiCGArlKv8XZtN0F/TDylrgwM1FurNKH4K94mtbf
         oIPmTlCMci+xV2RDiPBihCcizogQPT+xGHOzv/GaB8BQTFju28wpJwH/hMWHkwFHfeA8
         hmYnEsxSLzScAbghqsyPFTSqz8xIi8AGVNi9QJa+ljQx3sT4XtmR6fK+BrKAj4+1A++V
         fdDXzDU2ErHHDu5P+9MEaCZbPqUIEtjaG7bHHrpz1yQF8eOkgJAyM8Dg7vaY2kig4BTR
         AaYCJt7mFic7nZq8cMDKbXjNBwg2e2RQnQvumUlAntMFlWgqrFWw5n8OnsOBZSIuBsqn
         Q6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747951; x=1797352751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        b=yn5ITPpNopAsUaCpuR/f2nH1xuD/VREAIKg0MlVmYvk6l3cYOjSyb9hoH2dyQ2UCP9
         6A6hA8WNj+f+bKx7UEALx4B2SGzCR/kuu864haukVQavX3+4i34Ts09GVn0hRZo5W72z
         5RI3WfJHc68A3hZouSgFUKXZCJJrgvFxUCfzcwpgfKevFY794pYyCQ1R/QX29HwvyaPq
         tT6vaIvSHhyW93Rvu0M0GsaPd7gAXquZ/qRX3LxYqxnDyoRd2vD2oHkrcGak7UQU5sf1
         3vOfdnG+JJA7rMgy3jP7TFpEzWWxxHaYhTvbj9995XSY9rIncyatOV67XfZ2gCN2HNm9
         Tzyg==
X-Forwarded-Encrypted: i=1; AL+hErEMFgpVrSLJCTYx4wvc4ip+P0uOVsxttp6PiHHbV5bfZWHP2EM8mmutZTlw4fe2DwJBQ2QtjgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B2+wW2Mt6rDf5PBYUxmNFR31wcfuXUMOi+ajg7DUcl7wk5wZt
	6Wxyj5Xe3yzWaCgK7CblWqj+brHKtAPix4ipWA/XruWPa55CUb7jEI5pe4uDVQQY4NAlpT5zpR+
	h+Fd896JZscP1evkyQhKvEWjvUWw3dv4=
X-Gm-Gg: AZFdTZeM/iAs+vSaRO6v/kX7oo0xjpkgIjbePmZ/HoEYOqdob/BkIy3OO1tEZbdEV6Y
	TEPvF/m7MWokOiL3XVyf1usAGMXZzoYRYyNUNluNKmQzeUjdJzSf3YA/w6WbHym0zt+RZwYUMME
	sKUOvOEICoHCnWLQEsgg330u4NpK5Mdycic2gT+rz6Fs0IhdPFQpnQ9Av24eDorRi8ZeJ1PEozb
	c8OmK021X9nMzVbJ9YkaNipt/71NYQqciff0OMIWh0D+9jJNsGJ32IZolqz5idLwp5kDOGCqeDZ
	L0ctJo8l+wbyYVy+l6qd4trAC+JnwltUmHyXIN1Fd9aXt3ohovKQC8a3mNSQiY050EJkGIg5/3C
	L/uWFnMwm+6x5O8EplgiO2nhCJMvkZ9IDS+f+OZroqb+NWhH65dLixsuNvls4AWo76SK5TF7OFW
	PhoZGIsqBeCAaNUOM0VZFwVxhBiAAHl7qZVferKQ==
X-Received: by 2002:a05:6a20:7fa8:b0:3eb:3c15:48f with SMTP id
 adf61e73a8af0-41ac5a49d24mr2832985637.32.1796747951475; Tue, 08 Dec 2026
 08:39:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
In-Reply-To: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 8 Dec 2026 11:38:58 -0500
X-Gm-Features: Aa3M54ppVrbNRSpHDIngJ44GRU-KD6zkHHBVsBQRJL2F2Qo1Iq_cZnlEpI0lEfg
Message-ID: <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotaslabs=
.com> wrote:
>
> An addressed send can create an association and wait for send buffer
> space with the socket lock dropped. Its peer transport is already
> visible to other senders. If another sender queues a record before
> the creating send fails, rollback tears down an association that can
> still have receive events on the socket. With message interleaving, a
> peer can also deliver data before the initiating send copies its record.
>

Hi, Ryosuke,

Can you try fixing by rolling back only a still-unused implicit
association in sctp_sendmsg()? like changing the check under the
'if (new)' branch to:

                if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dead =
&&
                    sctp_state(asoc, CLOSED))
                        sctp_association_free(asoc);


Also, as it's checking !asoc->base.dead with the fix, as a improvement you =
can
delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_asoc():

@@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
sctp_association *asoc,
                if (asoc->ep->intl_enable) {
                        timeo =3D sock_sndtimeo(sk, 0);
                        err =3D sctp_wait_for_connect(asoc, transport, &tim=
eo);
-                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
-                               err =3D -ESRCH;
+                       if (err || asoc->base.dead)
                                goto err;
-                       }
                        err =3D sctp_sendmsg_check_stream(asoc, sinfo);
-                       if (err) {
-                               err =3D -ESRCH;
+                       if (err)
                                goto err;
-                       }
                } else {
                        wait_connect =3D true;
                }

and in sctp_wait_for_sndbuf():
@@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
sctp_association *asoc,
        for (;;) {
                prepare_to_wait_exclusive(&asoc->wait, &wait,
                                          TASK_INTERRUPTIBLE);
-               if (asoc->base.dead)
-                       goto do_dead;
                if ((!*timeo_p) || (transport && transport->dead))
                        goto do_nonblock;
-               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PEND=
ING)
+               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PEND=
ING ||
+                   asoc->base.dead)
                        goto do_error;
                if (signal_pending(current))
                        goto do_interrupted;
@@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
sctp_association *asoc,

        return err;

-do_dead:
-       err =3D -ESRCH;
-       goto out;
-
 do_error:
        err =3D -EPIPE;
        goto out;

Thanks.
