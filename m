Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038084;
	b=F5mdyOd05uPl4kxqFiZGNQvi0AVHN5zlolSLaoqCdYEmmpKJwfsp/avjEcvn38ngkigT
	 B13nFN1uHwTd4/F8M4q0U8Fc40rJGtnLw98YHgx9Xiw2oY10DEjaEmCE79Mxzw6ZkLU11
	 ExC0Y8H57jH4LBoBWH7Vs2NCaU7V5C/gBJ5fYDf/yXXI2RsPkovvkLw5O8udVBGKdfkr4
	 1VeyI9f3eV2gyMwswjI1wVE3WsRims47MB0KIuMhUnPBMuGZtD2a6l/l128vqUpzYK2S1
	 gVfawT6gXHf5OeCd/ctRWUbdDipqQB94sB2jOaMzUEFUNHD19BwPS0BZsdxRMNh0LhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
	b=gcusXfN06EGRMvbbF5fW2wIiq/q3DGoQdPGA/RJERAh37CWhkmxdIOKCfWK+zuYrA+dP
	 UhmUqOQKhdtu+FLxBgAPyIjnIlESthfPPYvEs8WAr/EjJZ81w1gx8OJ/Ey4+sisvjNWAf
	 Upwh2I7YWwG+VaNANfyG0tS94s9eV459kNoxC9gQdBjhTgWCMWGcJvwWg6gmXtMIa83aB
	 +KN0C9AA0Mjtafwpw0pOoCBFw/rA+I3oKPnDpyxB1avoLgvXlPVPkO0tJF8kJTOx0wHoZ
	 TDA/XYmIjCekYxxY2Ph5844rbbQJ6gCrx7O/4NYll8XUcPJPYLKormOr+6yHOEzsOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b="oQ7FLnT/";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3E8606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3E8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=oQ7FLnT/
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso73268925e9.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796038082; x=1796642882; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=oQ7FLnT/XnfE9Ok+bf0mr9BM1/lGNPRvx5HNa2/7cAi8i1dEb13Ta4EkxDygMyH8CG
         tzOm08khlF0T46YPktkOElqZOJbQIiYAWyxT9ZFCPbLkk2h7/Tt6idzu/oDw986YfTaU
         PP9faGjGG9sMjHK8eLiAhx/gK0tdsua9YEpVGoQltgwVa4dmIUx9pa0LabgPCzcZYeCp
         e76QiC15ih9SXOnRkFI+mGi2TDRhrxS3Y/7c85A9IUuBlAS61Ho/y1BMyWPRrUxQKmse
         KPy66NHS9zFmeWRIfAIC93f/iEZLqIgFViKg2yiDOMjqVFmL1D4iBaHRqXCq6lcaivzc
         pK6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038082; x=1796642882;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mONssKHa8KidBVRPW8Mhv6UfZFzP2eKHFRCSHyjtSxE=;
        b=DWiwJVvBQ+2XHrDu61DghiXe8JnLDnQLt0NTNoywX77vpt29i7k0rYZhdSaS0OXuJg
         eMyWqXJQuqEBu0aKbkW9N6ZlHqImA6ZEfRLMfuReCV7s11WZM8jxrFZLG9csLJ6vBibT
         DBzIcm/fl3HOP5ay8nqXaFELg6G8w1YRJn6PKSQQEyw76mPNKJZzM6xjXJ/iW2HXzQD5
         PIfEFkg+A6cssz4lZ7xfacrnh07N43mLp2na34n5W8zdREd5oq6jXip3TI6z3BReY6/l
         cZm5ieFTaDrEafMRHqSfHAMvWEVPuVksfQxfA6f0B0tnk2eU9nzqNEscOiQJ8Us8+BUw
         LMSA==
X-Forwarded-Encrypted: i=1; AL+hErFkYDjPXY328BPr8+fM0p1pbC5dB9jJduJR1ehiwcYuYeD4XpdCDNJNHE/IdWaqLbf+9Ai0Mag=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WBPOEPtWFuCF1L9su2OvS2rjCvt2/GDTVtZCZv3XhCWNYl5jB
	D7COWVVfHF5HHyiz5EfBzs+KD1A3vScwE5buTw8lo6qYP1Vo6wYhreLxh4GDVqftaQ8=
X-Gm-Gg: AZFdTZc1zW4B5UBz/8dkMTbalMrAeOYBlic+9WZ9uQoVvxSko0yDaBE/tdrPlnE5FMg
	j88u3YRdIt1g5SkxMHuaqBcSZOW6GI0olHiFGRiUQs4MyiGoHZShv88yjOERaJTywIVeWiCBtkK
	z7lx+anXS6SnBK3oMr0esJeERlTvpTRm7GPaR+zhs5LqtiEN8xquFh/fG95MOBpvIPnGwKuKAWg
	ZJ1YZSVruLTrDvFjTMUbtfla21YyC3ENGVGgysHK8RkPREU+EEAHHy/oqkD49TRh5yh3LhgI/q2
	HJSMXlEWoUJQt3tWEWM4/UBJhHQ/x3vE1dyd1bVKKn9NcMFT2/q8GAfJpPzI6VAKY789fRvTOij
	Kv+QRzXJ/FUzyCNSBLq1dgeHxOss9+2KsE+fFhYqugdOTz72os5a/PNbT343eBkXYLLfJnGHk1Q
	8jxvPSnEQ7p0NJv560BmFWu1w1ZByKdvUEINvxc9ziskQqKatbl34XHOOpthvqzwMmnphqYYVXx
	UGgnku3G4Lyt9PCQ4RHYQttbx9j6IpOwtTgzbZry+kuaJdI6jDg/7sW1PqLe5YmPCpopj6v56cu
	1HXdZFWBHsS6ehZsf6YNyUGc081yNck5ZfWiYS0HEuTXPfkO6iiZADAgO9Pyxz+05FE+VA==
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr611673205e9.23.1796038081851;
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
Received: from somecomputer (85-127-104-29.dsl.dynamic.surfer.at. [85.127.104.29])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm847699855e9.1.2026.11.30.03.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:28:01 -0800 (PST)
From: Richard Weinberger <richard@sigma-star.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 upstream@sigma-star.at
Cc: linux-mtd@lists.infradead.org, fuse-devel@lists.linux.dev,
 netdev@vger.kernel.org, horms@kernel.org, pabeni@redhat.com, kuba@kernel.org,
 edumazet@google.com, davem@davemloft.net, miklos@szeredi.hu, vigneshr@ti.com,
 miquel.raynal@bootlin.com, david.oberhollenzer@sigma-star.at,
 upstream+linux@sigma-star.at, Richard Weinberger <richard@nod.at>,
 Amir Goldstein <amir73il@gmail.com>
Subject:
 Re: [PATCH 02/10] fuse: Add a public header for users outside of fs/fuse/
Date: Mon, 30 Nov 2026 12:28:00 +0100
Message-ID: <zbda5OkUTua-5INAeeT4dA@sigma-star.at>
In-Reply-To:
 <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
References:
 <20261130082634.2750846-1-rw@kernel.org>
 <20261130082634.2750846-3-rw@kernel.org>
 <CAOQ4uxg_9wvd0KqX=DTUXs2Ky1500TY_YZ6YhrSbg8_9qZZ-nQ@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Montag, 30. November 2026 12:05 Amir Goldstein wrote:
> > A driver which implements a userspace backed device on top of the FUSE
> > transport does not have to live in fs/fuse/. So far such a driver would
> > need fuse_i.h, and with it every internal data structure of FUSE.
> >
> > Add <net/fuse.h> and move the bare minimum to it: the request arguments
>=20
> Why net/fuse.h? Why not linux/fuse.h? or linux/fuse_types.h?

It was suggested by Miklos some time ago:
https://lore.kernel.org/all/CAJfpegvN2KdMj_7T-OF1PAs8xZiU3f4233AvigaXwwRAsg=
QEjw@mail.gmail.com/

I don't mind using a different path.

Thanks,
//richard

=2D-=20
=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8B=E2=80=8Bsigma star gmbh | Eduard-Bodem=
=2DGasse 6, 6020 Innsbruck, AUT UID/VAT Nr:
ATU 66964118 | FN: 374287y


