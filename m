Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800597;
	b=V5txqIZZPjT84Lp/JjPpYY89YK82r4Pkp3TR5YAwy8XipvmjtWUlzaSNNdUio8U70aVP
	 Jz/dkRKc0JEi+QSc2eIuSHNb2/G54AhtzlxDRNsTbneakgq4qYIJJ265EGUSKUHv/ZziZ
	 uELb5TNdHWtKDZfCkLFtS+NbMQxDH+K9nWA/4sVCHphUVVp7pD91KSXXoulIUZR4tT3Ax
	 Upx2oVyfP7oUfYGGWQt4sQakhhFiBAVYixBxnJOrbb49q1yIlSn+sahegDBAshnmOeMM/
	 pdcqRo+zC7AzSOSBSs6O7DSHMyzcQPDdFd4TPfUBr79QV73cwZ+zdpBo+05pxjHxdMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
	b=t0XkVSQvtcIQkbBNjz9DUn+B9cSguSqvgKkmj9pc2+fAHnDRY4Hlo2mDZEHzOBVfYRId
	 Q2x2GsX8QrF+SxXNy+825Hf6cNylHpLH2p+5t6HE7W5f0bJEpjg5jQ43veDJ9kM3/IIeA
	 FL1KaZy2NFfQ0U9uWT/RJsoaWWYPGl3v4uqVwpnNqCFm1ON87I07anZa9Z0S/5XBRq3m/
	 Hh0btBd7BVYmA3hoEacd6fl2W9D4ZJj0eO9Ya0BaCb/dvPeaumxxSmw2t+VgCv48TYgk7
	 5qNTbYwRLaLqDC9gGPPbnmMIxye23r4H8d8VimWbTdIsnRwDTsbS2tolgbM39h7vOug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5B9606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 21:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso1287728b3a.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 13:03:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800596; cv=none;
        d=google.com; s=arc-20260327;
        b=gh6nD2xZD0SRv9MkzgdEPVDKzkq3Er8aUStnN3qpzU3TXfq3PtbvUSEDAuiol9FFNe
         sQM8gIzRALs4AlkenrYgwNnMEenQstT5c7Qzde6cEPR7DvnJzNFDsfcqBbcop1Ig6C06
         Y0PTAfluyfgrO0zFzffrCkU5d8niVzoIFi/G2Ww2trOj6T8IH4wREbvE8VLCrqGpI8TW
         uzHAo8VY3qtYNUWdZ+/N/YlWzCFXWvR55XlrHdGUF3bdwWITBrCIYbRvrvmewmY5Rj0x
         L37dhm8XYWAoXpMqCfHYxHmwK7OiWrjuGwYd2qC0pMkfY8S4stWOC5HOHzo3/5r4gHXF
         eHbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        fh=VZncGMKdm/oFIrS4MNLPYuYRRfVJQnDkI1DRFvPMq8Y=;
        b=KFGW+RUhGSAdlHSpZ1lYeWbiw44810fVJlUcPK6Y1xjLZzmN0vaj4Q1Heb9OmPlXN6
         vMZj8RWi0V3TTHg5jYMs0/h3PcdYkmdz0n8WlRqEBqESjnCcU1gbW/s7APs7/jzBO0tq
         g/uqhrw3sVKpMORX7uWOMJfCo41X/7DVA5GVGOVHOCYQqtCuYqNdrlj7YW2ynAMK9xXH
         nkVDMBbKxvUT2Zr9k+B9skKwNPkJVrSUvDouqfDKyglfddLKmQrJymPT7z0f/hBqkytH
         tWK6fqOt/qEyrAeeYZGxdZrmb53VcGB+2Kn3sYDb+0tWvoXeXAjFl2FmRg5hRww77+R1
         hEXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800596; x=1798405396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=0YHIgsT9sb0LpWTviyC7rrwyd24VwuCwgknYgVjbKorU67ZnkJCamX7EAPBhpDGAzM
         D4rAKRTSCLHFel5mPVUcfubeCJNejvwbcHeSNGgTTEEna0FZyXex8JEj+T614JPToXob
         CRyxdN7PGgQQ3BlDKlM1XVNCyOsF8JlP61FDaMOCN2GJJtu1fdZ9t8w28rl80nFqs5F3
         iXrECdZRso0b26ClNeeeeRCcfpbcunCGZa+IHhyi8BhIUxRod3UMz6jz5S7goj4u/msO
         Iks5bUQR8lfwFbhSVAxhYKP+iwk4meddhAUc2N1CmLTMx4y/E8hs8cDurqCSubvzZsNg
         3xzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800596; x=1798405396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=a3t/8ojsw+qeaODZC/OXGNs7vhe9FloiTFkxsWcQ3YVhtoGpx4rS25SPXdGHOi17pe
         fTbeeIVJAPbZUAHXgSMyII9IBjtHtokjvuBWPPZscsN17W+Fl1qoi6/y/c8/1K4emA05
         K3iG6Nkc+Fz2K6c7TTZtfzs7TQ/NDPUIwC8cX64bgxG0MYKmc8ztEOuQztDHFhyrPigr
         lYIkgD7fhtSybjSLciD3wKaPnFjH4HrTGn7Bqz5Vbc3irPOWEYxS5Qfdwa7p1tuazzy+
         z0OmVGHpMqenJ7tEWgSJ+0hyvvabB3Q+vTZhyQSKt7zJ0Rov5xyn3EXHTpwf8mAVxYdH
         caFg==
X-Forwarded-Encrypted: i=1; AL+hErGoT/7z8Bu+rAMrHXvmvT5eg3ZeAchBxY1QmyctTP2EuNKPSpzQYsCizDWDXk0OymFzcCPcv2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVna5gW8UHfitUMXJCe1mke3Gbmzke8FS0g0uXKl5bTyi4amEC
	5xlbcn/De6DdVMxjI+aih0IpZLmc3hVBnpc4bojkQV3nrFuQJwKYDpcA0tXiBQwwe/7Yjc2SNRi
	1Tz01eXuAVf8FjNJylg/ZNgH3iLMZSYQ=
X-Gm-Gg: AZFdTZevdI/DBrBUpmtsye61fZ8abfo1sQcxrlQRRXQy8bf3YOYxa7/8oNQJIoiVUjV
	ubT+Q3Yl53w8TPEMUiSRpuJykbY2KKebEIuCYuowZerDDPHZWY5xVD7cD6XqfhvgdXtOPfcZTOw
	TBHVbZ9/P9k6ZPiD6wpwGwlvpL6dE18bUrt9T+lquv93d89/g2jWTvb4CO7k8s9fR7x4XNwxaQd
	HEEZM2SCQ2PXis/gPDH4IgSiWxNzXfxMvnKECW0HXNjINCsrt/DxvA0gL9cDya7tULMxYPKBhgX
	V/OpkdNXgPiqVLRrdkPtiXNxdWvYTtKzG0oE/Ht/4dtUw/ZlGnH96s4ZIii/sUtTu32kuR/mA3N
	zjB2rrQ/oLeXRY0L4ZzhoufYAGxCIjbODykA4qlwC8Ih0uz5z9sNJkniHJEnc/EA4H+dZtgvk8V
	jFb01g6ufffpVZ+XYfKh/RsyxfRGNEavX+XSxxWYxVmhxrK9chplgORHCBRw==
X-Received: by 2002:a05:6a00:189c:b0:8f2:2d23:345e with SMTP id
 d2e1a72fcca58-8f240bd8b38mr3718307b3a.44.1797800596127; Sun, 20 Dec 2026
 13:03:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:03:04 -0500
X-Gm-Features: Aa3M54qcJIvVJLzmvuC0KAHRk6gECdW2U9UM2PZhYgn1CSHoCkpL2SajMZSF6ZM
Message-ID: <CADvbK_dnLKzjrNqTk++CDsw__s0YhJ3dBG6zgD+DzVLqf-QiAA@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:11=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). What happens next depends
> on stack auto-initialization:
>
> - With the default CONFIG_INIT_STACK_ALL_ZERO=3Dy, new_value is 0, so a
>   zero-length or non-zero-offset write silently resets settings to 0:
>   proc_sctp_do_auth() sets auth_enable to 0 (disabling SCTP-AUTH),
>   proc_sctp_do_udp_port() passes its SYSCTL_ZERO lower bound, sets
>   udp_port to 0, and calls sctp_udp_sock_stop() (tearing down active
>   SCTP-over-UDP tunnel sockets), and proc_sctp_do_probe_interval() sets
>   probe_interval to 0 (disabling PLPMTUD probing). rto_min and rto_max
>   return -EINVAL because 0 is below their lower bound.
> - With CONFIG_INIT_STACK_NONE=3Dy, proc_sctp_do_auth() stores
>   uninitialized stack bytes into net->sctp.auth_enable and
>   sctp_sk(sk)->ep->auth_enable (leaking them on the next read), while
>   the other four handlers return -EINVAL or apply stack garbage if it
>   happens to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_udp_port(), return early on
>   reads (!write) and hold sctp_sysctl_mutex across new_value
>   initialization, proc_dointvec(), and the conditional WRITE_ONCE() and
>   control-socket update so concurrent writers cannot desynchronize
>   net->sctp.{auth_enable,udp_port} from net->sctp.ctl_sock.
> - In proc_sctp_do_probe_interval(), return early on reads (!write),
>   initialize old_value and new_value via READ_ONCE(), and only update
>   the sysctl with WRITE_ONCE() when new_value !=3D old_value.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress (including multi-writer contention on
> sctp_sysctl_mutex across auth_enable and udp_port) with no KCSAN or
> lockdep reports in SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh
> (all 24 IPv4 and IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
