Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009403;
	b=pdNhg2IYNJOLargoWt64n3zpQrx6Uy6GdRD5kwZ58n6ioLrxSs1pej7LtvI2lON3KNsv
	 7X0uxQo6r6xUgP9bCZcXPxAc4BCweW6TdRciE76oidzVzMDrbqxN6Zg1CuegCY5EKtw5e
	 KrkpWBz3xLABZahDwHePtn7/5KR/jR9yHrCVN/nJX7vxhD8u88GkZVjtelsgxPWNeOLYI
	 MzA8nqJEput//Ncur30lMQrYLXeDEsjn0C8Q+Tj5bCfAcY9KVLBj56KE2Etn+VtfXfDWq
	 EYVJeEMTVdjBaGhKEnphHRvy5B5A8Otr0SQxKU0s9TTN3gg4Pq/SXr+sNx/WwivzMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009403;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2H19ILuanDtg5TJ6KgiikOpfPkiTFwAd3w5VNtkPItM=;
	b=SuDahAnRNxMUUUYs+96h1W17dvS3gGB/CKFf1chBqdtY0FkUGr6S2lcm8vaGl0oRt8CB
	 9gPtpQbZ7dmo6Hvw7KKi6PGMCmFxehOsdCf+cvuOPKN7SlDh09AiSiJq06z9zl4ftCxkZ
	 al3+mgo8vbfJRfi3rwCHuTEU/TTvB9RfQUZgOh7JU7FZBOUzsVb3yLEqbWBNxHs1Yqk57
	 TDRZRKfd6CjI9J53dDPcI6RNDVQWV03kNzRfUD5Kl0USVsVrfJqdMdNdqAgBhkABSI/i4
	 pF/l0SOCJebRvJGmO5Rehhk1/wPF89cldjRKOERdbSPKLQKMzn0zMT0e2ijLk+3+C6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oyyBbkav;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19090606A68C
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19090606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oyyBbkav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=2H
	19ILuanDtg5TJ6KgiikOpfPkiTFwAd3w5VNtkPItM=; b=oyyBbkavTSej9EpXFv
	nAi7p5qRwldkOXPhLbbsNfrb1l2NuxEHA77DXRk8tErMOvryu1srpY3Ygp6Gnt9r
	2hb257g7fI0ws3StTVjLpeUgTKTfoUzRMoOzbnWWVwdFKIEjaXV69E/I496/jwsm
	un/6SLbc1UeKRovTk9dDOROkw=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHtjj5cStrdTXnQw--.37037S2;
	Wed, 23 Dec 2026 15:02:18 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: aconole@ovn.org,
	echaudro@ovn.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org
Cc: pabeni@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v2 0/2] openvswitch: reject over-limit IPv6 header chains
Date: Wed, 23 Dec 2026 07:02:17 +0000
Message-Id: <20261223070217.727849-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDHtjj5cStrdTXnQw--.37037S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFy8Xr47AF43tF17tF1rCrg_yoW3XFb_uF
	y7tws5J3yxCrWfWw48Jr1fXrW7GryYyFy5Zr18XFZrtFyrtw4kZF4v9ryIka4kG39akFy3
	GF95u39Iyr4UXjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1ItC3UUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hpATmsrcfrwugAA3n

An over-limit IPv6 extension-header chain can leave key->ipv6.exthdrs
partially populated while flow-key extraction continues. OVS uses that field
for flow matching and upcalls, so a late Routing header can be missed.

Patch 1 makes the extension-header walk report an over-limit chain and
propagates -E2BIG before the partial key is used. Patch 2 adds an in-tree
KUnit test for the exact limit and one header beyond it.

A code review identified the mismatch between the OVS walk and the IPv6
parser limit. The KUnit test exercises ovs_flow_key_update() directly. The
over-limit error is propagated by the key extractor to its callers.

Tested: UML KUnit openvswitch-flow passed, including the 12-header control and 13-header rejection.

