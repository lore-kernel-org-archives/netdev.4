Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363627;
	b=SsB1EBGMdrF/xqloWvPtSzE8eH3aCB/hmQ0t9GcExlFKvHzUwa+N47mlXCBFG1qpu02w
	 DOEmiOLF76wGTX4SjFJgj5ZMqZvQ9LajY/RThRB2vb1CCXcmu36PNLv8dGaRu5Brc+Xyw
	 ONMt89a+hiDB8JRCN2BumIYaBtnHks/n1fWcDm7dmJbge77KTJaI2LCt6Xn9x2TX04tQD
	 3gOIPhE3dfvFTVynhhfRqZr7xAbFkV3KTsUDnquka/7rcoZu0QkEBMlZL/ICi0e/lfkjd
	 NtOEOevWHKIU838PGRbcE2AY0GhSYGeQsMAh6UXx0JgrMp9sqrg16HpuqrltuLip22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
	b=pSF/o+jUymlmxLeP9JWD12GSL+Uv6I6B80Tt3vve6QLvUTlK+1MtNrjRTU82uvYY4/oI
	 vEk1uYvBFrcJUeu/VFhXs0UW0OdMDEZt8nJtCtcmTWnrt7VyjHhpJcw3rRdLjNWD1lAjM
	 4nENSqHEfPMcrYosOksYIjPC09EfPPeFPyEVvp7P7z9kcekyc6eKU4UxQZm2gdycy0kgG
	 ZB++1WhuN8m/J0viiUs9G9UyTuAMo/DQy8mOlF2UKbNq8WfOHYp5sAS68v1BxtgNcPUNx
	 TW9fH0oTZ/C9HymF1QScdxwKoyVw0NvZ7jN4PT9KiSxMVM18VFAKInyEqn6peJrDMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eSAWKSfY;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B092606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B092606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eSAWKSfY
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so501836a91.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797363626; x=1797968426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
        b=eSAWKSfYZNLJ/uPbF7HSFZ0bf5fUqkBsaaYn/5m4DaCtcPc4bLLAcYae2mZp9GzM6n
         /es4aOFp8pX/56ZFKA7wYauppvMwB1v7/zwFluCg6WRqYmH7zUPbdGyI3XNwUpqaRmaD
         znPnz1LMoDXYU1FlNFk4nwHR+2JOU7SHGCNN3YjtwIa3ECNiligmrCdTVQQnb5zq6/EK
         T+qqI79zjq0Nl/WlwzLAJosUwQ4PePkN6jFbtMdxOP9lF2eZHXqWy2LZsUFPQRGCK4WU
         ORFA3qi0QgzoEhmIXrT2B+wHNrj6x7Gk316XoiREue9twZxyuY8z1Xptok1v1PD9zkys
         9EeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363626; x=1797968426;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0tfFtT9YtXtP5KzGNgm4mShSbbBA4I+utUeqSk0xbw=;
        b=i9d6FWOQF8kumpWtk/k3ZW+5v03syQv0+Qed56AqhMzMOJ6AX8cb5SoV28Zh2jJAfu
         XzXl/4rKR1HkfqzxRMi1I061TJFWj2MwHUas/JLMiOBuc5+Y3JmHC8uv+ITPJFUA9rQQ
         FkTqvYuuruiaunmzOXTVYlHAniW5Krs0gSKPyqxgdmJaA2V02n9iyr2G4DAaOHWRZHh2
         dPVR8PYma2kZA3L74iIOJPFRDw+QwtMnLHveyVFm4fmEw5l18wzmgBYNEdqderQGInYi
         QaLkqo0miEXk6nnnUDoF6c16shAaK+tUv6TndSuNywvpyv5B4AVTKWyufRVEKhnbRMpk
         mbZg==
X-Forwarded-Encrypted: i=1; AL+hErHpQ2y/U0HjKIInurHi/cbJGKaLIC7iO9XnQt/khm4q0tpyn11oybWCFq74pGIOWeCcVZU/4Dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAd30kDRmIW8nK1ruKn2QgIbDhRse44KDHmbvLSndWlx0tkEhm
	UzmcmFsAw0xbZeUf8giBA6oVwyE+EkwG1/i5uYFcIWlamPwDt4uNxWV3Ga4OzN8K35Dw
X-Gm-Gg: AZFdTZfhwQD+s7nvKHrNZP7p73NDofDtx3DL3SxRkHmSuCYQOJugx1+ZGd3IaqGvc5P
	pVFE5Dtvpz09WqINr6U2ooMKTnlRFR1kKH1ALpVMjK/XAIia/79mrgjoKfSG4YjdiCqbXJHejJ9
	FmrBydiO/7pNJhi+0DtG6WW/vrPsOVCSEsHhFkgzTpKj+kNoWLnamerM3UF8oHMeSfypVKER6x4
	9ws0LHpPFy1qomxRG62hoBLZJz7nlrVWWlCkJxMFwNCUO/GE8whlF8/uKdBPipXNZf1u3W6oonU
	B3lXuPtzmFQEF2j36D0idBaUYhX9zLFJUw2pyETtB3Bf8Rjri3Vpk/zxwTXHzBCXNotf3WtSE0E
	MAVbOh6MZo6XaGJy/nvWFGvxRCQkeXjJZfX0M4coUsdfVHO99q05NjgoZBij5lPAR9L2kImS+Hb
	Bmjd2BtIKH6C/mnSzkLhrt4KqpM35sYCO08mJOW3jn3/tUztFCPI/xtsnvDkNGwF4J5JXGkJ78d
	+lnkSIJpnX6xFPtnmneEQMyUumoE0YCGRFDrhWzzy9jO3ruKQInXZLbbGqYwUccEO5I6B8tXb7e
	BjBmluczMgitynyR8pjBEhMSfP7GlteW6HNJdP9/WQlLFwcxCS2oyOox9ExyKW874RBcozliNzO
	dPuzClPmcM1aG3FF20I9rZgnZLpsANAtqD9PoaYxsHVoIdq3uCfxq7jqhwjL/WgLTqhyzpbPGn7
	SkBpNbg+7aoFc=
X-Received: by 2002:a17:90b:2542:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b945f1ac41mr503393a91.41.1797363626166;
        Tue, 15 Dec 2026 11:40:26 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm5744014a91.9.2026.12.15.11.40.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:40:25 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Subject: Re: [PATCH net 2/2] vsock/test: add test for SOCK_STREAM queues over INT_MAX
Date: Wed, 16 Dec 2026 04:39:48 +0900
Message-ID: <179736358890.694131.18116534031226532973@ikotaslabs.com>
In-Reply-To: <179711415839.3136.9591195710436320360@kernel.org>
References: <5de243819ed0eae06d089401198c894ed9d9ae73.1796693971.git.ryosuke@ikotaslabs.com> <179711415839.3136.9591195710436320360@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Thanks for the review. I checked each point in a 6 GiB x86-64 KVM
guest. Results are inline, along with what I plan for v2.

> Will this recv() succeed on a kernel that only has the SIOCINQ clamp?

No. With only the SIOCINQ fix, MSG_PEEK returned -2147483647. With only
the STREAM fix, SIOCINQ reported -2147483647. With both, the test
passed. The test as posted also failed at MSG_PEEK with only the
SIOCINQ fix and passed with both.

> Could this patch be ordered after the receive readiness fix in the same
> series, and could the commit message name that fix?

Yes. The fix is "vsock: avoid narrowing the receive queue length to
int", posted separately and not yet in net. My current plan for v2 is
one series: that fix as 1/3, the SIOCINQ clamp as 2/3, and this test
as 3/3 with a commit message that names both fixes.

> Should this test look at opts->peer_cid before running?

Yes. I ran both processes in the same guest with --peer-cid 3. The test
as posted reported a pass from its local run, without having to connect
to any external peer.

> Should test_stream_large_queue() skip unless opts->peer_cid is
> VMADDR_CID_LOCAL? Or would you rather queue the data over the
> transport selected by --peer-cid, with the memory checks done on the
> receiving side?

Skip. In my local rework the client sends SKIP when peer_cid is not
VMADDR_CID_LOCAL, and with the same --peer-cid 3 setup both sides
skipped. This was a single-guest check, not a guest-to-guest run. I
plan to carry the skip into v2.

> Is the control_readln() window long enough for one batch?

Not when a batch is slow. As a diagnostic I added a 25 ms delay after
each send_buf() in the first 32 MiB batch only. In the same guest, the
test as posted then hit the server's 10 second limit and failed with
"recv timed out".

In my local rework the sender checks the monotonic clock as it sends
and reports progress about every 3 seconds. With the same delay it
passed, and the normal timeout is unchanged. I plan to carry this into
v2.

Thanks,
Ryosuke

pw-bot: cr
