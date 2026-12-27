Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798359382;
	b=GN6N6+AJ7C+u61CI8nqQVWxj3fOmxhWRn/XF/9SVESd5F2rUZ+oKgi7rLnEnzLNenETS
	 s7kqVwCkA/ZkH7LTWwa5zANBmk15MKF/6te0FmWsbssD4oRADQVPTy/SRR+4OmiYeVlur
	 iIzJQQyiTDIuJdjw3tOOZDe4KJ7rVTnXKyHy9Y90AlibWeFQuadf2gaHJ7mO8kMgXaAb9
	 2rUnUs6zhOnH1hWK2hBJoixGg90uesPuoRRkzT0VSA4G1kiaUfXjlFYk+RTdgyYnj8Wa6
	 xnmemll4nrYC3A0S+JgU8XiV7txoNaPtaIKVTS6KyUnEyCRcNmGxCgRvrlU9Zm77vtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
	b=m0dosXoTEAfHqnm9oa2CjjE+oM0XSGzxsqzbALUwfueNTVQb+erjT0pDyb5OuywymhOB
	 uv9ypPT7QRYv+qy9PI8pvPQ55LD9tC9E5r+jd/4oJ4zF/Ihri/X6tGOH5olOHYuD7VvWM
	 EC0tcunwiGBxmRX1GgQePqiQRHsUyH7r/TQ95DAMLNh/JI+tiFiBs6xjoREKKCBoftobh
	 q6DZn89PZqD8dRHjHln0pNbEvsp3Ehcb+QLeQc271P+GO3km+sM6rIUPbVKX2D9z1XHbw
	 pGkVghOEq1CyiRDFCoWPaFFjW/wow2t85vSK1RgD4HSAULVzusbZb/fMmsFQSZWmqfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vruxrLi0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FBB606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 08:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vruxrLi0
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so5253106c88.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798359381; cv=none;
        d=google.com; s=arc-20260327;
        b=CQhtbquL809/XKcJ21CSjGtcFGGXF4NBxlAOPjksfqZYAG6ce6NapQOq2snPDVqHf2
         20N01oqNpjML+SVyknj1GQsj4GQ4035LfuRzeT2j/aIWw9eIPK41Q8FuSkc1/U6ah/n/
         JwK+ag8teu5RT/5x1168kOLEdOJiDf6Sf+v6EPJyH2RqL60yyIACGlnAdwfg7BQZwQX8
         brI5gGh856vpxpyGcsdi9HsUgXnhVsWR42acdirOcaPcWdO0HdS5gPcRY0OR/FigkPmX
         qCxL/A5wAXswsMaStquqCcRpqS90Y//GBVSHFbJLES/2c4rf2jHkHKIOFh5VzhPVgCWy
         1iMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        fh=qUCzUktt5r3dMVVvywca1e4LWMysXO2lAlk2Tblzo5Q=;
        b=dv9+nJLeFyZS/Qg1eFpZElfvSwEwDbzYMaKb1SLUhNocaVYQaFYBTOVh5qN/7xfyHt
         5gQdDur/i6NHbBqWQWkHWN3BzlIMSizv4Ow5cpOC3uVa4fmkPq1GRgl6WzBVhEfheCrW
         RpGxlERSGubHyhb3QWcqQ4uTLbn1YbR4KfyGX3P7lDfhH/7v/HbmdWvXrtgnvVp674Kf
         T4s8GLkJ1morGaXn1TWXADfkGGvpyizK7zJlB91PfmRbojKCdmLzl1WfvaosSLYuNjWe
         Me8jIejGPzRMvzguZzx/olLKi0T2NS+HCp5oWy4Ch38qKtSN0/xPC1bMEJQJlUI4fYGI
         vwkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359381; x=1798964181; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        b=vruxrLi0NxkJJvhzajDUG7WVL4bAFaxnkUY7l7IsdJTwOxm/rTHv+3tFHKWLoAf3nH
         KzDdtwm5rqBvcC/Ug+Np8DOns5WI81yAKJvBeq+hn6I3l5mb0T76GzGHZKsM1SY3JcpF
         zqQTPXj/MzoF2+SCoH9cfqty5bw8dw31uti4PIv6fhV3YyFWKI9+mKDOJXA/ZQN8P23g
         rRUGcOd9r1V8OUClUNs+2wtlF8sqiFlhBdSIJnQX0w3DqR8abOJyHRWVwARLyzsiDsTI
         sIpHWpE3ux+GaRh5ERynBJ20ra6F5EPdTRy4m/N/RYE3oF/R6nmN9N2VlWQHaGhluune
         us4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359381; x=1798964181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TLngMqNAjfBHzLOXKs7pJ9s93jfXyYUfOXvmfV3WK2k=;
        b=yjpxix6yHqJcwxPkCZM5DyefQsX2K04EG/BWzv0C9ZOPFu13uJrjkYA9SL2M+99qV3
         WD2QMXaPWFbp0h4/zvATkL4tI7xzvMa6bP+mILWhDlxF506RaIhhFM2GQ10pYGjURTid
         gMf/uXljfA+ly2SOp/upRr46ySucXquEVMvN10MMJ5lrf+zeS6AOes1qWPNaMYsuan3y
         BiqggI1F9uQ81Ln0y0jeSTXPdRXMIVg+A7oY+0KuSOYMWh39BvicbmafeDgXbdd3OKkr
         VwVdejteB0+zzwJ+WKsP0CKJ70pXlWvbQKynViRLRzTsEu0n9geT9SnCpJpaM6MPd2QB
         wjow==
X-Gm-Message-State: AB4q+uHtNs0WiBMD9aDFmKqel+tUBNMa7a4lJnwc52SfKi/ykUhuINkw
	tGVuNSMUDsA15wsgvQY5PCAOFwVGob6UTJDgP7R0dp3IYWwQy42dCSsjJoqIt3ELrsiMttfLh51
	absKansSuCo4w/WmERsHJTg1KxAiybnRTlaRldi7L+Q==
X-Gm-Gg: AZFdTZfnQQ4bP1q4NWi5+HLrM0hNk4qR6rh1owRYuJ/eGm1gHGMv8E5rjd25lLS7Z8n
	cL9Oxw5qnIPsHe8kJyVYJ3fsBn0GYTzMdka3xZoYSYQeqWDj/KUwmknF55p9f3ZwFHSvLGaKmwx
	K8iaf2CZ8UenDfMNIu8iJ2ql53eNHqo7oz9L3ybSMJX8z43T4eRFyIQ5Xx++/fs2td/SlUeEkD2
	Fh0fPPk4KQy/zKP3r2tdDZ6wnim0wtN+kimXwgQAf7PNI6Gte7IclCXkMtERRRDEeCv3xWlecv+
	/WPH5jHwmsSR7ZJKiMaMV9BnTZ1oVAksXFcWyP+8LIAaxvGGDBDYii2z05JFYZT+TSOjYAtRsDC
	TVf0hhogusdOJtLjKyz3Ws2VOx8uvluvuWtXJmrXc79XsLw0Aha3F7qsC/198DpHQ6cfUe3xeBa
	kbw16uVFW3o3+VKwPuSRbcOyRVxB8u8sXlqC6LHuaVX2M6bceiPuS1ptmewCdct8YffaVztV5FJ
	J1JfE/Xmprmt7h9UeA=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id
 a92af1059eb24-1c9b6883eedmr15476361c88.10.1798359380540; Sun, 27 Dec 2026
 00:16:20 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zirui Wang <zirui06@gmail.com>
Date: Sun, 27 Dec 2026 16:16:08 +0800
X-Gm-Features: Aa3M54qYoBzro4mJrK-5tbjduWNsHpKIw9JhNWGOwRUOENQMaheiT-cu7GCvOkA
Message-ID: <CADPU4GihFiQN3j3fYCY5WzczPpWppiToPGi7hrsdHNK-jAPOVA@mail.gmail.com>
Subject: [BUG] net: ethernet: mediatek: wrong RX checksum mask on MT7981 and MT7986
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Felix, Lorenzo and netdev,

Could you confirm the RXD4 checksum bit for MT7981 and MT7986? I
reported incorrect UDP delivery on a Redmi AX6000 (MT7986, OpenWrt
25.12.5, Linux 6.12.94). The same apparent mask mismatch is still in
mainline mtk_eth_soc.c.

In an isolated PHY loopback test, an ordinary UDP socket received all
four fragmented IPv4 datagrams after reassembly, including two with
deliberately incorrect nonzero UDP checksums. Clearing only the RX
checksum metadata at TC ingress kept both valid datagrams and rejected
both bad ones. Udp InCsumErrors increased by two. See [1] for the
reproducer and independent observations on other boards.

Commit 5e69ff84f3e6 ("net: ethernet: mediatek: use ADMAv1 instead of
ADMAv2.0 on MT7981 and MT7986") changed the descriptor layout used by
these SoCs. mtk_poll_rx() reads RXD4, but both SoC entries still use
RX_DMA_L4_VALID_V2 (bit 2). That bit is part of the FOE index in RXD4.
The no-entry value 0x3fff sets it, so the driver can set
CHECKSUM_UNNECESSARY even when hardware did not verify the checksum.

On a GL-MT6000, grzesiczek1 reported that the checksum status tracked
FOE bit 2 across all 65,011 packets observed [1]. This is independent
evidence for the wrong mask, not a direct measurement of bit 24.

The proposed fix is to change .rx.dma_l4_valid from RX_DMA_L4_VALID_V2
to RX_DMA_L4_VALID (bit 24) in mt7981_data and mt7986_data only.
MediaTek's tree makes both changes [2]. Gleb Pesin's feature-flag RFC
[3] touches the same receive path but leaves the masks unchanged.

I have not run a kernel with this change. The successful test above
used the TC workaround. Could someone with a test board verify the two
masks and help take the fix upstream? Please let me know if a patch is
already in flight.

I used an AI assistant to cross-check the sources and draft this report.

Thanks,
Zirui Wang

[1] https://github.com/openwrt/openwrt/issues/25717
[2] https://github.com/mediatek/mtk-openwrt-feeds/blob/4ee9f9640bc0793fb148ff8d56f8cd076f57dc09/25.12/files/target/linux/mediatek/patches-6.12/999-eth-10-mtk_eth_soc-add-hw-lro-support.patch#L457-L467
[3] https://lore.kernel.org/netdev/20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com/
