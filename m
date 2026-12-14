Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227330;
	b=hVj639WhTI4opyzYbF/R++Xwzjt0RRYY0ozK0O5e6B3TAqmsEQi1FqGf8+9/657WCbj+
	 1J7vTMcKs9wDN82UpArz/FtpDznFM6ZMUogk6KZXDTyNYdKWQDmmuD56l9FgN6KWaIsq/
	 7602WAPdzUvRIeiJnVdgHIGGVJ7gKAtAep+lKBn9JLGXV0kAF1602tryHgsvEYRPP+aRI
	 KJ7O35GfdyS3A/orvTWiUpTQg6ZHJWKlZFM7dd9zTbVqEWuWtLDsCvem7adSoP4hzgG3f
	 0Fh3T0XZQqk3937SI2M4hPCScK9NHf8kvX4wOcyQnfoQD7e9bPF6pKaxSkgvXfyJitQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=//4jN+FbvOubFSy8dBxs13nfQ1/CuqRwn1/v2GG9GD0=;
	b=iR0hUKIo5SBUQTH4N5Ii9EjeFKAhY0HPDrMXlMmUygMPGjbtLqINTF4ZlkTtyGTPYd7q
	 uevnQSFP66x4q8JCIt64gL+wykBKgJqnJGZix/lxr6I7NcguCcRNUThrAd6AxoCwgjiEm
	 XTy3B5xexWouvF6VQiCdtmcRf7qtpYbIVCahbSFJ0tGk1XW4R8ygLy3Bdec3E2eBZRlhX
	 t0ff1ne8avQ7yKDjdcw2tT7AuAZZsqMDstc2QuOvfk2eaDo+tWrP5ANodZvF1tIGwaGeS
	 A5PCfvfgnjgktFdPBnh8rXR7gNyVnQJJfQ5glGT9o2izOP9HgXEGlvdAvgSR8/YCd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcWrxktQ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42366606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42366606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcWrxktQ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2477234c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227329; x=1797832129; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//4jN+FbvOubFSy8dBxs13nfQ1/CuqRwn1/v2GG9GD0=;
        b=KcWrxktQmnotixd1SEUTAKQV4R7n+BMd7DYOJoC4HcEz+UtyfQrcUZ9aVIEi7tV/q4
         OLKd0djji0QuOBeeWLtud5jpZ0gLcACd6/vChKHyzyCZQ4OJmkiskHVnjX1kcHSZTXlL
         HhMY4wzO3wXPpV7uyyWLUFxZ/Hn6M18Dhy9N75l5u8H6OM1r8TFFTJKfmOLe5vAS9Gww
         gEOiiZcywV2bEI+ZKEsBLRqLctEzOOXhZQWxVG7THGXDuKZF7+bFW5SJHJ/T3V7cTKT3
         R7ik9st3i2w7GhfhdTRuFU1avVa12OYH2dDZPGzP6k9O4K6Bc5KfMXi2fC8wN++RdtZz
         k8fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227329; x=1797832129;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//4jN+FbvOubFSy8dBxs13nfQ1/CuqRwn1/v2GG9GD0=;
        b=qihtly0V+rd6d0jJvTTKBBx36+yRtZkL2p/jsl55rwxs0lk6vB3FqD4H9HvJo0ndWg
         Wn8+nJNxrvVGIDvwVIgB3cUW+UTytZvboxZkWy+GRStaC244QMkNyhbHuc6j8bPHP2BY
         rQ7Y7FkuZeezecT6dx/OGsbNZpE5G72JGl+WGS67PC2F72SzWvl4lw18kwk8AbdO+mDq
         yz8qzcYKaUmWYCzYMc2CRdCP/KXGTLZr7d31pvluDYHf/bHIO/mHAs4p3JiUcq29BniX
         37BQB9e4jex0a5Qc7/hCe/7m3Qo1gJBhhxYsslDIyUy035KIyxI1eBeiAi3/dHobHbfE
         PQyQ==
X-Gm-Message-State: APuU4Z/e9tBDDz+ll8MuIYUQlphvG/n572F5jMznMiEHGABtDwShgZZr
	VvvaMoX9viA6f/CnZoWY0eisxVE2o+oz1EpCoQ8SI6KDOMWkzE3RYxTP51RiD7U4m/8=
X-Gm-Gg: AZFdTZcpn9/wKjLWItI4bt+PPxA5UJWMCafcMnmeGxIvc0+dZwArsBqNMqU5h5wpZXp
	aHowo4SDKj4U8J9g7OFYM9bgoSNOVqyG0LvNNSOSm8CZ0UabrtUyDmw/MbgFqFWZy6L2tvYj1M2
	z8NmKBvO1zV38/ADN362MrdrAzHTvh8ZBvG3NgfBMqOtKPeCXiDXxgavAQQZBc/bXne9vj8kHqY
	530g9Q0C9i3qj/odwkCMXUD2iIYbUgv/rVm2gSy6viCiewva9cw/i/9yrZWQzEwk4xKeRHXzSNw
	yUtStORb7W0tvvD1AOBZdsZVHppVZWKQ2c2cG1KAujDxvqaQY9wTV12/IVBnAyDjDWqJIwLEFFl
	rChVedZ234b+ZFrS+kQrv9kXEVM8okQkig+jaq/jTDQaS/S5l/oEwuDR5HBGefhjkQHezLuD+Io
	L8omfbU0+qGns2beA1Krd6ghrpr+I4DdN2oqkwYeiG4tts4LV//XPhxMDlDJZBtWdmyWJwrefWJ
	N4T20R/OP706QdKwfr15VNCwv0DKiCg+424Pj9dCp4ElFsROXZH/Up5laWorSjW3GtoYDPDjXRl
	aCoqJVNMPIW1t/Ip/A5Th5LZHffTTFOMycZ0QnGEbd0c4OoIONoVRzFKFbMHVUA+gJQ=
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr3660998c88.29.1797227329135;
        Sun, 13 Dec 2026 21:48:49 -0800 (PST)
Received: from reply-ilya2.eml ([2a0b:f301:421:223a:bd34:6c2b:9c7b:8fdc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm19694745c88.1.2026.12.13.21.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:48:48 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Ilya Maximets <i.maximets@ovn.org>, dev@openvswitch.org,
 Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject: Re: [PATCH net] openvswitch: keep CT limit pointer type in teardown
Date: Mon, 14 Dec 2026 13:48:42 +0800
Message-ID: <20261214134700.279521-rreply-ilya-xuyuqiabc@gmail.com>
In-Reply-To: <1efb814c-9628-408e-a267-f5f22ec31c29@ovn.org>
References: <20261208202112.54949-1-xuyuqiabc@gmail.com>
 <1efb814c-9628-408e-a267-f5f22ec31c29@ovn.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ilya,

A correction to my earlier reply in this thread, and to v2.

You asked why the other rcu_replace_pointer() users do not cast NULL. My
answer was that the helper should return a typed pointer instead. That was
wrong: v2 changed exactly that and the warning remained.

I rebuilt sparse from the LKP report (v0.6.5-rc1-94-g0d159c10) and ran it on
net-next a53bed05 with the OVS-enabled x86_64 config used for this tree:

  - the CT limit call as it is in the tree        -> warning
  - v2 (typed return), same call                  -> warning, same line
  - the same call with NULL cast to
    struct ovs_ct_limit_info *                    -> clean
  - net/hsr/hsr_framereg.c:103, a further call
    site that this series does not touch
        old =3D rcu_replace_pointer(hsr->self_node, NULL,
                                  lockdep_is_held(&hsr->list_lock));
                                                  -> warning,
                                                     "got struct hsr_self_nod=
e *"

So the diagnostic is not caused by the way this file returns the value at
all: an untouched caller with the same bare NULL produces it too. I only
demonstrated the clean result for the CT limit call above; I did not patch
the hsr one, so I cannot claim it is fixed there.

Fixing the macro itself would change the temporary for every caller, which
is a much larger change than this report asks for, so v3 casts the argument
at the CT limit call site the report points at.

Your second point: the series has been on net-next since v2, and v3 stays
there.

My earlier answer in this thread was simply wrong; sorry for the detour.

Thanks,
Yuqi

