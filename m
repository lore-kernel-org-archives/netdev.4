Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552456;
	b=aBsq5qbaZ2P6JPL9RetCKj1+/XgwljitW2pZpvafpeh/6AD3tGa8qykSPAzoPYni23rF
	 mIq5LUP/pkapTggplG/P+YyUzrc2S+KK4odWD0/4Xi2vxiTL/0rJaypC28QLQ72RDNlcX
	 j8+soXfJFr1PW3rEwsfItc8ZpSio9obtD7+Y9lrmaL14AYAhjeOS9WnqwzUKbhx3Ry5Bf
	 tAcFTRTseltnAaUDqOSCyqaV4qzqzs362FsTyE/qLrnh67lpC17UpwxsJioBLw3oMNOTw
	 2sroC7duZkSBqexkckHjCgsSLVHBqYohG3ruyujBG3XSvlc4GJtNq+lFhlPUznlT2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
	b=wuL+0C9cXfj7bejAonA2Dri9PUaNp+zIA9Jj4oO4nFjkGJdkpkgZWS3iWBQWN8OMBuec
	 3kVBQilQckShF84cCrGc7e4xeLbbkwVzmL1oBzSdHAHoZxsivTpHv4IPmmUQYCq4S5oW1
	 uHZSlUinamEjiN6oyrQRIil6OqkzDqYIIsA4PFzElRWO8emLh8CKh78fZHeDnFFQw+wib
	 s9tWl9synxLazGYCTy2M+MY2OnZVmlKatjm6nShWyk8ass13jwBomCV53GD5NnXHv2PJY
	 OfPnUG+4cEzFljaw/bCgM1QmnPVUyF785D5loEhZqcTu9um9EsfH4r/ma0nzf1Et30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkKSY5s;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0744606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0744606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEkKSY5s
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso2911453eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796552455; x=1797157255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
        b=YEkKSY5suAaM7VDtB1yIYKMDSCmN2uefChmbdh6jZYeRtnkHQxEylcvS6+gmE27wp2
         S9jxUWxo3gsejwqTMDX+lq2BpY6XR3W6qEIUW5Il29w7qX2CBFRxcLdfKm0LJvzRlpZw
         NhCWMn66uEQG1VEniA0JS/x7rqC2I/9ui+xLNqTJk+vXHMCqqq8kj+073A4PFt9KNTeE
         4pQZ5RmbAyfi8YIhiverv5mWkumeAiArV9iQzS04d5GCEdL1en/rr2tgz1miQ7H4t/yE
         3ssO5ZhjdRSPz68LviAMBBK0VNm6TST7rmre/G86SGQLVkApxxzNPCUwC/0b81PCjP7q
         9Ttg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552455; x=1797157255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSt+X0+pnjB9qee3vBXuh5/ZVEMBKrtnGsKGemhY6YI=;
        b=cZUPuoCNrd0tLrlPzRwznYIMCCiFlR4SsOG29CSDVITAbsXFl1+bVWmtnnevtQJNgr
         6OMI0vdxZq9bGVMneqwHMpR3y0jHDFjU/7bqTZzKjsVqgWHM+cILNApXQjwDejznDsqz
         HJxMXbdcoL/5tO1Y1vGOyLFtf9YzCPRx+bJTt/691o9aUMvynelWHbcd8DOR+TQEHlsJ
         EKvIIqSSM1zJW0eBdR4ymE1vvfKQCDiq0a1wmAK8CqF8tKvxZvgJVYt4v/JqBIQsbzKY
         mSIZSCqApV2f2ysZbJKQmtv2lYOseVBAzcDw0t+36laFvPwsLQubnadW4BqaMrbPFN8J
         T8kw==
X-Forwarded-Encrypted: i=1; AL+hErEh9eFAhiD3bEEa74xwM/5XSogoG0hLxlU9CHj2Qrl/4SYyEfqSX+zs1F4M4ff8ybTqbjiC7a4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkMzeOjIMvMynCgHpWy8rqdOCMpbQoR7n6jmWM/whfL7Xp0xaA
	rMhV7k+ytkA/VLNBrYVqXWuFtg71G8XwHDh1hZ5v8dZ+7ifPpmc73+0=
X-Gm-Gg: AZFdTZfofjtgCBQBH2vgeKxcvbRBbcwIX5vXycwzBL9dae93QS/8CRw4xVRk+RtAAAI
	AkHJvca2ZZYFrVFVwGfRv5+8UomgZ6OcIuvS/kxSkpN9YiTAstwqGBbefQh0aXpaSCrUsN540Z0
	EX+FwpttEx2Zf7Kh8UB4WMt9roMkcb3MxXhiIE3w6ZlIfLgMKEcct6WrRtohaKPNTOcZ8+8Ack9
	c6aZtzhSKbGSfBOSmIXOiZAEwYLkAAcJvBiutcEhFNvpJj57vS5xhMJWa3v85e3UHQJSU2gng1l
	wTaTOn+7Z60NaoIa8HpFlLgrfMhnxQ1NcVdnjT5lqExYodMk22/vsneFpcJ3+l1fj8X60soa+76
	gN5GpjSD2YNeetzntdQC/DZqvzJgObu8KEW2X31ggfVq9jiWX5VEKve5cHVHVHFG+xJ4Tnm3Xyq
	EbAW9NaIE8PjTEy0ayo6rbAb4dktPFpylck5APnE+iBTp1QidPG9XHT9y/+g0j7h4cYYSRA6bnu
	uooJ9dOB5WnXWR9L2soMx7iyEpZqXaNuPOh5o8n2k2eXWLhCuCbzJ2cl1Fvsu1ptGVVW4l3LwPY
	sXntIHqxZCBO8AHAt6ZE
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr7034044eec.11.1796552454773;
        Sun, 06 Dec 2026 02:20:54 -0800 (PST)
Received: from kali ([39.52.248.243])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm33937507eec.21.2026.12.06.02.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:20:54 -0800 (PST)
From: Muhammad Umer <mumer.mobi@gmail.com>
To: jhs@mojatatu.com,
	jiri@resnulli.us
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/2] net/sched: reject binding actions with a goto chain of another block
Date: Sun,  6 Dec 2026 05:20:10 -0500
Message-ID: <20261206102012.2264-1-mumer.mobi@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A tc filter can bind an existing action by index. When that action
holds a goto chain of another block, classification continues in that
block and the qdisc owning the binding filter can receive class
pointers belonging to a different qdisc.

Patch 1 rejects such binds, patch 2 adds tc-testing cases for it.

Muhammad Umer (2):
  net/sched: act_api: reject binding actions that jump to another block
  selftests/tc-testing: add gact goto chain cross-block bind tests

 net/sched/act_api.c                           | 28 ++++++++++
 .../actions/gact-goto-chain-block.json        | 54 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/tc-testing/tc-tests/actions/gact-goto-chain-block.json

-- 
2.53.0

