Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018411;
	b=x3k2FVgN3lfokOqdb9xs0wZN9ZSgCUkQlE6ReuaA4bW8yXiDaSML4yQvvuQY5gKvpoVp
	 y+mb+wVDuqSF+eDcRM/EEprrXoSKtnMLt+xETYEv4JgjKR9PfqmVgOKhCh/vt7gk09KBf
	 nMkGCBsVuECfPWOqF82j1FhL+OpBzqfKAleRAFiSKHgAVG91dKrm50lmFhHCR4jvBLCo4
	 XWfN57XS6Qhfdsd1ZLH6+BhVAowyggsQmnjP0zB3G5Ghat/WkxP8mcDnstT/6j7CeKGB1
	 6u2UXhki25goeLg+PkWAMP3q3RfpD7q5SKbsmbbcTT+c6DjznodFTnp/cGSlRgBxAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
	b=V8GhARgyRcD0Ou95XWcuMqpAfHzDOiPrBZjaL6Zvh5B9CINL9BdklG3wVSnEX3dpAWVR
	 NY+dF4dqCU+HSAcRgCxyGTMzJdfjVs0aYe94MTMlexRUD3mMXrCdlSut2A60belMX0qhh
	 ktp5rldenQ/hiIAMmektb8icFElNuC7xH6eC1eMRjadSRT2X4/4M5kz+zdET/Od3SfDat
	 /ncsxNbWjCgjVUktkPZbBmxXjy0j7EAGSHQnQyOGa9DPmxMYgMCpbFFA8SCE1dXos82iu
	 7EUUgxxzBkyZyfi4QheYpnY6t6ZqzgOb+TREKAGGfnVnlOX9qyxpr1QIscUnmD5t0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae2YBLva;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0830D606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0830D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae2YBLva
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923c1fae708so15394276d6.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018410; x=1797623210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
        b=ae2YBLva1gb9xCNhtyqgSPUmEtEo2YkK8iIsOY6S0G0Y/R+KIMT6mpIldVK16vrQOu
         jFcCrutVRqfyrMAc0bFqCbxCCjVXAvSiWFDmo+QIatbf+dwoCYrUn/SKFJ/BMRnpK4yM
         wpBhbCDt+oUdF+FWrLegbNlecnmGqXUjeM5Pp3r6xXjLoVaPcvq5c3qF9hcIki0yEjsn
         Wx9jLKxIQfFekb5sBIvAc2oRTGvQub+6gnblKM5pZ4Uj7acT9r/SLYrQGEAoFyfPqzFt
         S4rEP/TqFQt5ttVTzHnAfwryULlckLjccqgmcXbM4MSVOmAo4ggPhk4KyVcxL4Rp290a
         JeGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018410; x=1797623210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
        b=zEWYSiNaSJVOJSsUnqcdQOLNjnIRAR1vA0aMcAKpoHWMx7SGgjrMCdB4m78hgMctSx
         hmW9/PmJwu0zfuuMVMa/JaSrAJrHv9c2T018w5ttrEUe3dI8HGgsc+ekULuIZ79fumhR
         hpL2EZIUNs7/hR4CrOlXhhx54i/KR4EFymBPzckuybqK4un4zwtixtkg6ewJdSA39duN
         ybeZpS2axQCTyvvUuzlZsz5HQSSkDCenkoI5YAxH0MVIsIGmEysUNPphh06KGXz68RBF
         86iIp13/0Ue8n0YKT8aeKfoPUembuYZrB1givmDI37uKNqvWAnCUsBZkUz7Ysg3y+TlM
         DXBA==
X-Forwarded-Encrypted: i=1; AL+hErH3K+AeG6v2uTjaWRoocaRyA5SFpwRZXXFB8BZDjha4hkI2zGaAafbfiEdEM4MmdoKJB3dpCg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo3mna/W3B7WcjjOhd/OPlASIEGEO/o0u+3XVXV1+12nOuCZH8
	HGBk6FTVroB1qUMy+IKFtlzMkQRtNbms9e0c+duO0MXCKGa9FpoVyJBamtTwWgBXacc62rPZdV7
	WgJcGK3Qpsw==
X-Received: from qvww11-n1.prod.google.com ([2002:a05:6214:80cb:10b0:921:db77:e2a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:262f:b0:91e:85d8:f3ee
 with SMTP id 6a1803df08f44-923f3f37b3dmr6291486d6.3.1797018409802; Fri, 11
 Dec 2026 11:46:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:46:49 -0500
In-Reply-To: <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179607207060.562302.2730435649142138817@skku.edu>
 <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner> <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
Message-ID: <willemb.ef87710a3fc0@google.com>
Subject: Re: [PATCH] splice: clamp an over-reported sendmsg result in splice_to_socket()
From: Willem de Bruijn <willemb@google.com>
To: Paolo Abeni <pabeni@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Cc: Jan Kara <jack@suse.cz>, David Howells <dhowells@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Cheng Yongkang <teel4res@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, netdev@vger.kernel.org, 
	Kyuwon Cho <kyuwon.cho@skku.edu>
Content-Type: text/plain; charset="utf-8"

Paolo Abeni wrote:
> Adding Willem.

Thanks

> On 12/11/26 00:57, Christian Brauner wrote:
> > On Fri, 04 Dec 2026 01:38:13 +0900, Kyuwon Cho wrote:
> >> splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
> >> bytes from the pipe and then releases pipe buffers for as many bytes as
> >> sock_sendmsg() reports. A packet socket with a TX ring sends the frames
> >> of its ring instead of the iterator and returns their size, which can
> >> be more than it was given. The loop then walks past the buffers it
> >> handed over and releases an empty pipe buffer:

Clamping prevents the crash as defense-in-depth, and is a good fix to take
in vfs. But leaves the cause in tpacket_snd(). Would be good to address
that too.

tpacket_snd() should reject MSG_SPLICE_PAGES with -EOPNOTSUPP.
MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS and already stripped from
userspace send*()/io_uring calls.

tpacket_snd() is the only ->sendmsg() in the kernel that legitimately
returns more than msg_data_left(msg). Once it cannot hit splice_to_socket(),
that can add a WARN_ONCE() like iter_file_splice_write(), rather than
a clamp.

