Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813770;
	b=DymSDorg1FXPSOm6uibs0CNWXUZLjKVg4AaVBb8UMo9JkOhFRfHms2KWFKPfN5b3Y7qY
	 zW947EPpz2scJch9YHeK9/DogchanOgKvwpMwI7VC5f0NqrQ6mvWAOO8+zC3RIl1QVtfN
	 1HL8gJRWQLy7tWCzDcoOKy+Ok9pImQi7uBaor3IEDro7KdUQskvH5oMogquAXQ+eetBpy
	 OtPFWte5pedHOn0wph9zBCCFGknvPhPTPBtUCXrUjwj1cVnLBhCz77PtTgMGdky4DwIVq
	 gVjQEQu0UTzyy2K7w+ABAKXDrg3cN3klUc7b1PNPYjuzaJS/ksXKVQJAV+jP7XorWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
	b=xyBQekrhpKmnJU4p9rKxxX//fz0//90UB4aOnr1YXnldXbXzNgGu4pHkdm9MJ+SlBqF3
	 rXFSM3WrsoanfKQXaLupD223bFFEQWgjXkWMSLGEfAE7VGfcBa2BshWXI2MZ0KY+7BJcw
	 /JBdDClYT+tiKdAqOzCz6tWQpizXaSxUCnkFbisGLZvq3sKVrvpjupoR2Mkxk3tbnPzXN
	 gS24UnaWHKEenyOdxwlYrtYOqdv+3MEt+iHDyke3d/d45anGAaeSrai3jNnnk6+pa3XJQ
	 hkzLUSq3mvuTeyjTvDZX9zvON3qJ15UB71YQHm81chBiJ1r2CPWfVgiAZFGRy0l92gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQnoXgGK;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DFC606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37DFC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQnoXgGK
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b324c772so4805808a12.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813768; x=1799418568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
        b=iQnoXgGKBK4LD2yQzT7Mec5id0raMEeUQxkweYAaB/iYolr0Zxj7X4nudhKGwpIy7l
         04isvMWwIYgP/u+jpIwQ+vyAOXtv7bT4Q7VZo10L3k/t09xqQU21mBpmpM3dJBcg6hWC
         wPvEv+F1/Dhj4LGpylikMXEqUkbyJMu+R48FtUww2PE7pVp3B2h5Q5tuRXzwwVbI8Pl6
         nI7WW7RvTdBeu88YL59RZSJR78pYEJYhzLVLuyzUPevQ8f7Zmq2JuXPy9x3x1dJIx/9x
         EIU2nbLUWr9JTWURS5FoyiA+CxIKw+7Wh+Hur6FlFh6KL/9IxtIa9hzOjqVfT3MN1lP3
         K41g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813768; x=1799418568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHSsnH+BkZdn0TMU6bkiOwGqbYXoMz+glS/26ZwqTac=;
        b=dhSTNn3ze89lqk99UcnDjR8Ip2oEs7tGfsrZMUoH7PP+W06u2NiwfHlnCUSXkmngKb
         P+Wpwoi8i/2nlI5Atd3jAbM3fLnR21tDX1TQbZjAwKABAElknQ2RkfBqfiaQo483Q/Ao
         /LC5dAwDuRisx0tW84Nj6ME9Dti31ZkxSdrdGVYuHc3O79G3RhhczX2tn1JbTa7LPFan
         zv4w09gHW8Qu0UJShVFmDe6nz/51TD+BM+mNA4ufjTAMr5OuzTKp33NawR5wN2Y1YH9S
         8VQttUAnu11TEwLVdFJaWOenpNq60nDrGkYSN6E1DT2PEAaNMk3v4Ngge4bROZ7ZUUNF
         dq7A==
X-Forwarded-Encrypted: i=1; AL+hErFcrty5Aul+9WPNNt23InpMEirn4XVzpiSA1uDQHmaPXaNyxFXeOu+3VSQVFdN4ER+xZFVdWSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbZPntO7jv/xmciBgi63Z66DrBPPFtH08uYGNQ9SkOaUIm/j31
	qyWgi4TRgbqBEFeMzPtigSgO5lSuunubmnbSFdiI7VVo7hSNPhYqroBQ
X-Gm-Gg: AZFdTZf1iXcP4RwbTUBQbJqfTLlJrEukW839Xwae4jIioOukXZud7lDW/G+MJ6yqW8y
	9/rbiCx+EbdCBQ+AvHLQRNhOGXupo69ZJoC1vWGOriLcgFb6emqxB9naSLIrmHa92VGQGp9i4h3
	EuV596BpRSejHTJ2Y+MnhRWtMCD/aZ5aDpjuHipIuSxMF//SxdmmrNVvHDJwjNkC7wol094/LoX
	XG4NZjz4BesOfxZtPzNPl28aMC0R6/OmnnqNdvR3A/fIwdd64H67mYcaIgL3ABrXkq7WxckGsRU
	4/oJCErBeONm9Ywh97TdrDGpH6gclYdybsPD9iKtk3DKlvMDq7hoWMFwuJZJ35vS27gn/FI5ecV
	Ocv4s5hRnRmhJhbKhPn2Lfv+ddMnRhCH0YuOgg3rYYreBnNeh2YATdhD3JpR2KPtsLgwdeeL+vX
	cPopMjDk1xvX0U/UAOirU/yjjCdfPRiHyCv11eVbqp38g70pQWqk/gxj/vd1yt+xRXMz4f5EFN4
	21C0xmNVC19OH611N6aFaFllI7ZijE8gNMg8ViTIhFE0GupAP4I39AFXYYx1bXvxmChg27UWqbl
	Zd0djVcMSJCZC3Mw1Dwwwas9vMsWtoMng463dKXYloCsXb/91QEayrWbR0fDWwUL7KS6Uy58Nq+
	X+jFwXQ==
X-Received: by 2002:a17:90b:5903:b0:3bb:e710:32f7 with SMTP id 98e67ed59e1d1-3bc210545c4mr19307698a91.38.1798813768420;
        Fri, 01 Jan 2027 06:29:28 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm20078805a91.7.2027.01.01.06.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:29:28 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	vladimir.oltean@nxp.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH net] netdevsim: fix NULL pointer dereference in nsim_get_ts_info() on VF ports
Date: Fri,  1 Jan 2027 14:29:12 +0000
Message-ID: <20270101142912.894178-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nsim_init_netdevsim() creates the mock PHC for PF ports only, but VF
ports use the same ethtool_ops. Querying the timestamping information of
a VF netdev passes a NULL ns->phc to mock_phc_index():

  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  pc : mock_phc_index+0x28/0x58
  lr : nsim_get_ts_info+0x3c/0x98

Any user can trigger this once a VF netdev exists. Leave phc_index at -1,
as initialised by the ethtool core, if there is no PHC.

Reproducer, with CONFIG_PTP_1588_CLOCK_MOCK enabled:

  echo "1 1" > /sys/bus/netdevsim/new_device
  echo 1 > /sys/bus/netdevsim/devices/netdevsim1/sriov_numvfs
  devlink dev eswitch set netdevsim/netdevsim1 mode switchdev
  ethtool -T <VF netdev>

Found by reading the code. Reproduced on an arm64 KASAN kernel under
QEMU without kernel modifications or error injection. With this change,
the same steps report no PHC on the VF and PHC 0 on the PF. Selftests
were not run.

Fixes: b63e78fca889 ("net: netdevsim: use mock PHC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Setup: net a3aa9c4fb370, arm64 QEMU, KASAN, NETDEVSIM and
    PTP_1588_CLOCK_MOCK built in, VF created with the commit message steps.
    eth0 is the PF, eth1 the VF. ethtool on the VF ran as uid 1000.
    
    1) Bug exists (unpatched):
        # ethtool -T eth0
        PTP Hardware Clock: 0
        $ ethtool -T eth1
        KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
        Internal error: Oops: 0000000096000004 [#1]  SMP
        CPU: 1 UID: 1000 PID: 66 Comm: ethtool Not tainted 7.4.0+ #34
        pc : mock_phc_index+0x28/0x58
        lr : nsim_get_ts_info+0x3c/0x98
        Call trace:
         mock_phc_index+0x28/0x58 (P)
         nsim_get_ts_info+0x3c/0x98
         __ethtool_get_ts_info+0x334/0x830
         tsinfo_prepare_data+0x174/0x240
         ethnl_default_doit+0x414/0x1070
    
    2) Root cause: ns->phc is set only in nsim_init_netdevsim() (PF).
    nsim_init_netdevsim_vf() leaves it NULL, and nsim_get_ts_info(), reached
    through the ethtool_ops shared by both, passes it to mock_phc_index().
    
    3) Bug fixed (same steps, this patch applied):
        # ethtool -T eth0
        PTP Hardware Clock: 0
        $ ethtool -T eth1
        PTP Hardware Clock: none
        (exit status 0, no KASAN report or oops)
    
    Not covered: other architectures, selftests.

 drivers/net/netdevsim/ethtool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/netdevsim/ethtool.c b/drivers/net/netdevsim/ethtool.c
index 3d65be44a04e..28afb004a6ec 100644
--- a/drivers/net/netdevsim/ethtool.c
+++ b/drivers/net/netdevsim/ethtool.c
@@ -202,7 +202,8 @@ static int nsim_get_ts_info(struct net_device *dev,
 {
 	struct netdevsim *ns = netdev_priv(dev);
 
-	info->phc_index = mock_phc_index(ns->phc);
+	if (ns->phc)
+		info->phc_index = mock_phc_index(ns->phc);
 
 	return 0;
 }
-- 
2.43.0

