Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601445;
	b=W9ys1SlzEgBDCmvHVOJQYd09+6hGBxNpNC/C0vrrSxr7/Tk/hik+wb57x5EtoVCIfinh
	 BOhNib1M+5BkCNUnjHeTJVtCKC7/Tb+t9V5TIF5rCboel466IjNiduILC65bazofYanLT
	 ESQZZiIS6Is/wOYSZs18zWYOivYzTCMIXEWj0Qx6vddGiK3bskPZnNQvG/0NimeKriZSa
	 TCa5wbX5GKaBcxtBAzeJnp1KKamCJ+dVdD/cwhznBS7CAVlUcnXcdYLLSFHEH3IBjXw7z
	 nUXls3lVqBrNuSxb26PEYn1myFaG5IIroJ0RGf8EEodNIyzlyrpGS3/hLLHFJNR4nSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
	b=qsTNkZTXeDneS5Oscdw64Njcn3qme+Bm+tqqFyOGtHJBNSDOBFATcLmw62KQPWXulec2
	 8MhHgitVQveusV0zk0Ri9DKexTrQmR1MydJcPoR8TvJdBRoyr8e+OEDWFAcgLOTB5Mayr
	 QdQhsRgtfBA+1Xb4qX4qknv1N4bOQzPmkL+dqFLA3A/+6+jRGSiF1RN77QRdv9arYsLen
	 /YPOWWGlCNsMMltxY3cD60A5ysbCnQ/Xb7BFEYAsC5oqcSGifqQOcF2DwhPPLc3MNQbOV
	 LKoRcGNdXLAi8F12/FZz6yGCLYj7tiCE/hue9pqpzv1WLqFdny4I8vP5i8sI0ruLSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9yHWJfk;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB27606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9yHWJfk
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so2377122eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601444; x=1797206244; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
        b=I9yHWJfkGXUGFTe09AT10FCNMC012Iz+O4vcq9haFz/YllR59xcVexOj0dd4b72qef
         mPgsXL0yVDOGRz7+YRTLiebiFVQSzuggJOvXb8pTT0oIzQZnn7rc+oUKAfS4thAPdqyb
         5ZYTEEZHomYsPCaNkd7UBA1Yg8NqZNGaRAWYjL0D8QBKfOgAEj/KFBc8WZmVvA2fI0Zf
         FEqvqDqXvtW0wwOyIxi1FvRgzLnBA1OafkeEPPPCzie61e3qh9Ov4jnzhU+VochjZhlm
         XFcdMYFOiphlAnOIOGnjv8kdw0n0WNnEwjZWRkL37d1tXprRMgZLwjSCXMnxunu443Ps
         0lmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601444; x=1797206244;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
        b=X2nVaoG3rGxX4QPA5T/18YNa6Rru2LU6cfQA0qRhRs9HF689LBNsoKOXJjCXTBpoFM
         A+yhCuQc2AE53BQSWaNa2UafVs3sgTcwdOllNI/2qyVkAsxgc0a67ubCj+NBebn9cuXC
         sC9dHcBXn9uduL+YMxgUEcXj3hQAV0R35r/VxYqv5D12hblWz1SxqT2HLN15aF5VkBmX
         zdG11tftt8Hw7L5hKD06DTYnUqu/7qDU/bJl38zWEe6wQRRInJ6OLrPMRtOI8hKrCuqv
         JpiBmxgh5XNnPF+p6f4XqoH81BHlNyOhdzGIFB8hUvp8kOjnz92p78p7cYdENpNSuI6b
         5vow==
X-Forwarded-Encrypted: i=1; AL+hErFV47I3Db3HoAss0v2bxQXNxMzCTrjYP+ASlNzWtTl6UkPtXUL7GrITGw7f9rTf17zV4O8IyR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNEgQm17jhwrGKpi3BX64Jx6+c/8budcpQhApkqVAbelps+2W
	u1gORV/hnZ4w2anRxVYpYb/qvGAh2KBOenO3GO94HZsTIOIDLRdHUaMn
X-Gm-Gg: AZFdTZc6w1RfjQm13Ja5EHHGcObgBWBuCPz9KG0DF+F6VuyZFp7vhrNGU6Ez+VI6+UN
	mmYsa5rMdnAgDeiK+Ey/uBZfvr//9+wfZDwNtCdqKnRmJO1s1AE8Ws+FZzVKGKEbsdSPZ/nsMwE
	+zvHq3AL4RKEApNBLayEG42wtuvTDQW004wmomk2oNIEMjVSmdclXD9VzGKcEjdGlP9XYHspd1R
	38oLH2Tkzf5Xi4DwjaDAknU+eUEo+mRoE6MIHCArxEAwE/kBvjFgYjIxSwXLQcrHQ9UgQktkqf4
	t9jLztOddALaW/n8PVxbSg6IXbyIn5ChbU/WndziJkRAA+PaQZDhvLpTQXEounnN+XF3qUt5Yuw
	QUc3NRsM3rTEjFKd6HHmMtd9v2FyHmbw2HtJtdjPuUk/pUykWnWxKVYpVn3Qm2LDq3RNTgfiqXB
	kk9pWFXVgfCXlJTiSOIprles3amXXnkUVr5aALT/p+wcsxaacMS2KHME7R7T+XannQSOZSkYLqH
	T1a0nxPvYumG1gkGomGnhZeRPUbUzcDENQqhPP9L/INDefWsohFtYZiRmJHJsuVwMwrGRhai4K4
	A6THDvG99yrNW6qNHcK3ZTs+fmfwFJ+g+Ba0QKTgw9IapayzEZHes8by1KkkJmb6GsQeG0fjD2+
	SPqZanKjugIY5yyxoSbo6vFc/1KpMPQo8C9jCKZiIGpBqgOGQSOxny8xCox7RBT+auDb3jWJCXk
	M0O/t5CdXe90w=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr12135751eec.23.1796601443770;
        Sun, 06 Dec 2026 15:57:23 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:57:23 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH iwl-net v2 0/2] e100: fix CB list races with down/up
Date: Mon, 07 Dec 2026 08:57:09 +0900
Message-Id: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFX2FWsC/1WNwQ6CMBBEf4Xs2TXdxoJ68j8Mh1K2sAbBtIAaw
 r8L6MXjZObNmyByEI5wTiYIPEqUrl2C3iXgattWjFIuGbTSKZHOkEkpdEXEwXpUpsy0Obn0UBA
 syCOwl9d2dwV5NthyD/m3iENxY9evZ+u0lth34b2JR9qAn+P47xgJCdmX1mTGm5TNpbpbafauu
 0M+z/MHuEYfA8MAAAA=
X-Change-ID: 20261127-e100-cbs-uaf-05d7259c64b1
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2

I found 1/2 with a prototype static analysis tool I am developing. It
flags drivers whose ndo_set_rx_mode() and ndo_stop() share no lock.
2/2 came from the netdev AI review of v1.

Claude Code (Claude Opus 5.5) wrote the analysis, the reproducers and
the fixes. I reviewed every line and re-ran the reproducers myself.

The tool flags more legacy ndo_set_rx_mode() drivers, and tulip also
crashes in QEMU. Would a core fix that keeps ndo_set_rx_mode() from
racing with ndo_stop() be preferred? This series is needed either way,
since e100 also tears down the list outside ndo_stop().

Tested in QEMU (-device i82557b) only, not on real hardware.
1/2: join/leave with down/up crashed 5/5 runs before, 0/5 after
(5 x 120 s, 30,109 down/up cycles).
2/2: with netconsole, "ethtool -G" crashed at once before, and
3 x 60 s ran clean after (2,214 ringparam changes).

---
Changes in v2:
- Hold cb_lock across all of e100_clean_cbs() instead of only clearing
  cbs_avail under it, so netpoll can no longer walk or free CBs on the
  list being torn down. This also keeps the file header's cb_lock rule
  true (netdev AI review).
- Use dev_consume_skb_any() there rather than dev_kfree_skb_any() as
  said in the reply, so the skb accounting stays as before.
- New patch 2/2: skip the e100_tx_clean() walk when there is no CB list
  (netdev AI review).
- Note the analysis tool in the commit messages (netdev AI review).
- Link to v1: https://patch.msgid.link/20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com

---
SeungJong Ha (2):
      e100: fix use-after-free of the CB list in e100_clean_cbs()
      e100: fix NULL dereference in e100_tx_clean() from netpoll

 drivers/net/ethernet/intel/e100.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)
---
base-commit: 861f4e7af2e30a0ab75d0043a41d5d237d4208a9
change-id: 20261127-e100-cbs-uaf-05d7259c64b1

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

