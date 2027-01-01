Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814279;
	b=BcA0KrD2M8gMKeb9VEzoeost7NZGqUR13bOYGi7JlE5ZaOpRTt1vDa+vwqn2dnybP0Ef
	 FXRRqtnJUFwqPmKt4tVXhV/1br8E+dzoAewcK3Vm7fybcD9fWKvJDhYPrvlQVO6nOrg1j
	 friqbFAXufS6b7DTgBkhdCAgKNy8QeLicXJnb7eBsZQrxsnMXMxrv/01GIlz7mBvtiy4N
	 JZxJ75lR+O+GAXMVa13nmHMRz8RPp4y/GMf3rfzjatONZkyhR2tr7vJCeo8hqFpsBWKB+
	 aFrAbO7C7yH+fdG7EsuIHj71DJ4iT9Wok7mSUiFTH5GW6kj9HFpqmsMNKSTPbavNjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=do+ooVOXuQnta1en545MuH/YvdOC9p6zigNID4hqxU4=;
	b=4yD/W47smqpe99Wz27hfAB8b83tF2/cOM8yZ/R6IzSZunBSna6Le9+KDOIUhhUeJcxM/
	 VGSmj6c8TiqmrYoA0qMGBJ8nBAbQZEXRytS/CIYYRrjAR1fFksGhsq56PJwOI/AH9C/XL
	 QEKpEpGBslfokx8NhJVbmgQD4YxpkZ/ofVs8U919+j2bmSFI4z1/Cp39OWhdLkTxUEtpd
	 1rqRIxmjbyxL6BSfCoeBg1vdR+0bhbmk/nmUNDOeFCvRQPXxo7zwOvXAYrfoN1XyzN6iW
	 h0+IeT1AoflYLzFH8OhlyXlArb0IPLoQMVo3GiFG8MQvFXT0wJ20PQZplv1YiZvMZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVCRL02B;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1700606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1700606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVCRL02B
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce4b60621f4so1112378a12.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814278; x=1799419078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=do+ooVOXuQnta1en545MuH/YvdOC9p6zigNID4hqxU4=;
        b=gVCRL02B4z/Bipyq/gvUWHYp8NpBnAP1em7fzhmae6CzgXDPdhEMZEBg7/Hpg/pyvN
         9624aBnBsUhaJFVcsZYSsXAni+LW7xSoOG6P0ub00JqH/+1VWbMDg6PMyvKeZCgFOJdL
         daeIXyOATt0CLeHub6Mcofg1n5ulW4EuPZ51JelI8E2lIMOj7ndrFqL3pzMi7JFow6I8
         aEjUlJ7vME18KDYbOAx5GVORwAuT9EFPfwTszgaf71RU8zGeamquuYoLclOaBoXSOG47
         jxGtP6bE5DfkPoAP8igazt+HrOmPIZ5YR4H6CYMhBcCTUdAS8CMoneSk8vPQ4f4dRu9D
         q+LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814278; x=1799419078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=do+ooVOXuQnta1en545MuH/YvdOC9p6zigNID4hqxU4=;
        b=Jfi6WHr7QYCHpVNmjHxV3ryrTRDdYtMmh4Ek4+jEgXZEZsY0EG7cBnuXmnDL6hfQ19
         Fv+hwnDqzcUfDvrhd67WIPWrIJCWxxEKCnMwM9hs0E/K3LY9cD21mbNqDtH/Ducw0Iz9
         66RpXbZYVLthql3n50QQ3igChIGwKSAPT1Ve8ChkAAC+1hHNSptXDyRfGxuqAtyrJj2Y
         E40xP6D0K3K3zXv2Cc0DHCwueQwlmobqQ1+ijwXors26t1giKabuLMQxEqJmYihHcCeg
         ANJphLV4R/fHIq0/SEgcFoQ1N6KAA1n5YOt4tthxoRegDm9iZwSENsLrYtRis45DOp+b
         CHHw==
X-Forwarded-Encrypted: i=1; AL+hErFwUICCfQpHtBjBHxP/Fp+rTLgGJohgIlVOSGcKS9RdMf+1npewqB71T/2djcMJq125TpdOZ8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG8e0jmyF2mIbxjWNuPhiB6qVb/ucSsmPO2GSHRUKSPv/ueqZo
	gPbr215PPN7nSAaAAlQmh2f1p815g8RUNC0N4WS2pch8tEW2P9rwjWmQ
X-Gm-Gg: AZFdTZdhb/AlBOHFj6iJgZeE31s+vwRfcGNRsJS4YGNEIoLCWcLTaK+1VveXi2s8dTZ
	goNGmjzSWKA79HLkQNFY09hUEgTXE7tPWVOKHnjgvdpTTyBdOjLYgnDE0/+xXD58VJCW97rVkB5
	jt6cLzvjtu+TnYWopLF8v6bTgBdYYaD2n04Miz8R1j6J3Mp4KYWk4ueDmqgfEbB6BpnwFL4hd/i
	UsyIYqMz6HO1hludOAx5N5MOHBNMaXulA2S9EGBNJwi+aFaO2G0RlFLEDGdizGJGi60yMDkaYXG
	T/cr4EfLplo+3eMmnJ+HoAz4Hq6ISWtBzNTwSxL0KYjzX0Ur+yhMckwVW4WRYEjUob5vgZLDHBB
	alFzhy2DDKDw83JcQrniJg6qwsYNfYSZEM6nVY6ctHcK08VYYHbGO43jfQwxTuXhMvZ81aI4bYg
	vKOjCKwx/g+hbSRGjSN/Ez8oFmRyVtMurJVH9DHRDf6Eg3Hyqy0NR/JSfcqWX4NJ0kG7f4A5KyW
	6WLUEacjZhNi/AEH9ZcPq9jqVomeLAeTTz6+GodovkadzEvUIrzV4d0qEmWkz74JlQaEajHpRKe
	/rdduRbq2ztgUtVTixEztJu8yYhgCzfixKDPk5zCcl4r2nbsa8rD+vHnBizJQeoqwAkjTIYGdbW
	F31zKhsaVlMQ=
X-Received: by 2002:a17:90a:d2d0:b0:3bc:74d:bab5 with SMTP id 98e67ed59e1d1-3bc074dbc70mr18717327a91.60.1798814278205;
        Fri, 01 Jan 2027 06:37:58 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm53599107a91.13.2027.01.01.06.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:37:57 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Daniel Wade <danjwade95@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: Re: [PATCH net] rxrpc: Fix rxkad using the first token of a key
Date: Fri,  1 Jan 2027 23:37:52 +0900
Message-ID: <20270101143752.515-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229021054.1063-1-sbfmt06@gmail.com>
References: <20261229021054.1063-1-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 11:10:54AM +0900, Minjun Choi wrote:
> rxrpc: Fix rxkad using the first token of a key

Please ignore this patch. It is for the same bug as Daniel Wade's patch
"rxrpc: Fix rxkad to use the key's rxkad token, not the first token", which
was posted first:
https://lore.kernel.org/netdev/20261115121936.5523-2-danjwade95@gmail.com/

That one is not in net.git yet. Sorry for the noise, I had missed it.

Thanks,
Minjun
