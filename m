Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902681;
	b=brG0c/8+bS2oao3MRdQ6wJKCNWfXYf63ufiG3HydACPCea42PZX12rezJNUPYhxq0m4S
	 6Etcl9HM01pxm/H0jsa6sGFatgkSt9qUWfii5QSOzZ1D5QMHurwuqI99J1GKFQVbQ0Hmb
	 SR3VciosO6Lg9bua0NYRvyL5MdPDWNoV5tih3F2gzeCf15H5iHWdo7t9bQmhifQQrY8EV
	 DdwqaMBpGwep57bQx65CGhE/RuXsZkZhgVz6B4J0dNEXP2eXgYgnFdqaOT7hokxgx0Jlg
	 Vc2Oh1JLSetsn0XhXDdIoVkzeo/Qz3HeYF6A5qkeLobVk8rOlEWTDu1D4itQD92KhCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
	b=c0yUxf9bJEDS2k2zt6cFmc7BnzWcQYmCvgUVinvpcCB8nLP4BnD6yR6Dx9wiyTh6tpxJ
	 9fEB7aBMIHlIb6/QuRPrpxrw94lI09r/mh65SUXdoItuBJmg5wAYbHq8aYibIj3xYB56L
	 vNwgN7cWomOHMQpbZGqnTwtZhh2zQM6bSPSHArrI7ggkgNjfjVPh9HMXkk9dHV61r/Sk5
	 O1xvlDvpKX3F/UHrSc8BhYw+c1XnasMm/BwFp+NpGAZ8POD7aT2UtjXm+kio/flcB/tvk
	 +VmQP7Jaoy4hT0x6kzLRoGjJhzgSvXsl6T0BngrH+fJ8pTJtMEN9R1gpVnjo2lUBsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9B8606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so386030eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902680; x=1797507480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=ERDzdExQ7nAfwxqaAB4UpKIBAHLQ0k1U5UHE/lF2qSBw36ZNQHLk6S+2Ql2ji2fFt0
         lnFDrwl1sd6FsbONcsSdFnkHPK1rGs7yucM7qLdIOEq3ZpO0iqyXa38QWfo8Si1VxNXK
         wACF1/6j2c3pNEWAGK4gsZMMVtI048R6PS4e/yQoja0nVChJkGsug6d5wJaiqvhxcVaN
         5icCCQN3D4LOnSQcuSoOd7JnlZDYsXWGZHaRDu4QBJv7/6YdrFWRye2cT5oCbw3ARZKH
         7B14pElK7nOM2P6HIAxvv3JcTuu1yh+Fp1ugj2LaIzJggWX2hW3/vbrZq9jaSabpj6Gp
         lUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902680; x=1797507480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=D5rFcn9iyPGE3VaPgV2V3pMY7339BH4x3XF65DdMnFzAJ7sHGVlEfWhyTCxufexsQY
         RIzyI5PZt7tK1n5G+/gqExvCYuuIHJO0XrRVkJRwJJGTKDtHB1x6nHcw7603lH59eaLv
         +82nrKDBqv327T4gAc4K9QFKbIH0EN1WRdwzYtz9Ja+WMLVUDStNWgCoV06meg4h4U9d
         q4zxpUuzxXC1bk6w/A9VaoWiICjNZqdrweweMSBrLLSHe4REuSo6H+90W4b1+sVlt7Q2
         WcBy8x5kYMzH9kPnDpoOI88n6E+oqh+m+2zCkP/noJbXsZx/NJhaQryn4DhRYmbFIMRL
         tUPA==
X-Forwarded-Encrypted: i=1; AL+hErGqdT2kY+xOb7cDSn739v78t1Z3B/JRpliQ5iED8bAtXHUdFVnpsA8R5lbvv7UJZLqp6sUGWx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4w6L3Febg8RQFbsdb7RY6xJDVKQQAyr6A0p4DRqmcqvVXjdws
	arsTOLZauph55OsHh7gKtFuQO0lPb9SkUBmKk6Jw32xul6VDyqNFHHM=
X-Gm-Gg: AZFdTZcbVS+LXyZBr0yEkxAJE5F0rL3ocCIhiJAd1oXCh/EkW1gEuh1/DmKqPlodw/8
	MBeNzlrvoAbqtHK1rHQx1bSl8V4whl/vdRg1eXQs7ufJ7vhoT923q9DI0dfflNGLsKkdhW2aG7i
	BEsKR0wwOc5eFKX8a5XSSVQMltgME0UAIJFsYvHyIStT982oUbD8Y3wThOg+2ji/t0dJXVuXOil
	DtQpg0IvWtTV04tEGdkuA0RVifZflGlBVFuNzalRktvOYi5xfpxHGCVBX+0nUBt66rktxoWasIX
	7bK6q4tDdPiXuhtpSyA3SS0Fga3ortpcym9yWtbTv2VMdt3GjbT/fk0Hd+AJ45YEMZb8AUNZy1z
	NJjWUvO9TsGPuoRNaU5EA8mIrUcc15x8YyrZPrAyn/nmmXAJRV0im4elscknGHuXOGk7DFhvnel
	PbU2KanXvNT8/V+SiBf8XT6REDwz0deG5HzAZkdzFLZFa/2tUnhvWnPWAJE977xUvUYg04e017b
	qKQnF8rMRLLNDuUghAGJrsno3/13Gadl2LwT4g91QanFLE3OpJ4URXE922yRU61gUrg0Ho/Myxf
	iq/KE7w3l7op523Wrss2PrY=
X-Received: by 2002:a05:7300:ce09:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-389bc225995mr5140701eec.3.1796902680259;
        Thu, 10 Dec 2026 03:38:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:7eb::ca:1f3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm21888328eec.22.2026.12.10.03.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:59 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
Date: Thu, 10 Dec 2026 17:07:26 +0530
Message-ID: <20261210113730.31109-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179684187452.3148.12429880689347798825@kernel.org>
References: <20261207034410.311191-1-muralikrishna2444b@gmail.com> <179684187452.3148.12429880689347798825@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 06:44:34PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On Qualcomm boards with an IPA modem, the new qrtr_endpoint
>   selftest resets the IPA driver's modem QMI state on every run,…

Right. The bug is in ipa_server_bye(), which acts on a BYE from any
node. The fix is on the list [1]: it ignores a BYE that arrives before
the modem's QMI service is known, and any BYE from a node other than the
modem's, so it covers the handshake window too. v6 will say this in the
commit message instead of below the ---. I'd rather not detect IPA in
the test itself.

> - [Low] The comment on bind_unprivileged_port in
>   tools/testing/selftests/net/qrtr/qrtr_sock.c states a rule that is…

Right, the port is compared as a signed int. v6 will limit the comment
to ports up to 0x7fffffff.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com

pw-bot: cr
