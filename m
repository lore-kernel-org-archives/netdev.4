Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709625;
	b=slXCTT9ikc/jUxW9aRdwEtdho8RhTItWOr91qkvkTIdwe7Xu7N/ksgSrzXBsMS/UINJq
	 x/QAtEMXtsIyybKVC6tdaBZSZ9RiZVl+6wF7Cb3NZMw6xTkfFppnaFNG0mylevo3lEt7E
	 uYbQbebr8EIqRgfyX0UOjziNTGSl6KZVWyerpvuQBMLNstBEVm3xPO1zM3NPTDbfq5SzC
	 OI2YraBfXVaBGr41BU1gv9N+y3CvOpECnmn06wCc0LBGXnX6Mfo1QYI4i71llKjQdVLZe
	 oQejVnk0UzcTCHyASiXZ49+fuPqmQvePSmGP5YzHLnEtOcUEKSroqlS3pK0i90juk2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
	b=r8Bnv+nMkuh/Nf8efB0aEVxiZLTeAhwMEWXh43kY+raSDSsFxNyHJHvmhR6Qm+hjxsOw
	 DGGiUJwNR9tVdhjMAxweEpACMYwfl1RzyfwxXYqeyrEDPGumi5l7RoL94Lc4dUH306yvn
	 g+map8No0g58XXrll1Upg6XMNfay8eEfKqe8KiHRp08uxtU0v950QzRiyiRLQfpyOEBq+
	 neRxi2niKzNcdaesnJTRX4fEJ1irwruzeTGUShNSp4A67hHxSXrvWbhEO7JkH8Eg/z8mH
	 sQe9zi4mVPJqjbTrMgLkCMK2HP8wsbGy5aTyTB4pLpDP9+NC//3HJWppU2pv/ysXJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cNHn6Dor;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D094606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D094606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=cNHn6Dor
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so64929835e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709624; x=1799314424; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
        b=cNHn6DorFHoj5adjl4toDhasf2Iv2r7yCp/A8xs7Hyh29jmXn7we8O65XCHw7C+lNl
         39HPzGT12TB8az4HVKumqSm1Wi3xqI0AWC0FstsEZMW4nK+8a2K/WFk0YpkRIyBZ+qzP
         N0SQ7LOKuzk90sYJEfUSt8DzTu3WxL0yvB1906QzWAg16MFO/g7QSmbBiDLiJ8r6RLgp
         wp8wUqh1ajUmW8yYiQM/zOUGwumIh3OxEbKdCRiM0Ou04Oedae/3KCQF2Xz4jvebjPm8
         Vuw8++e7IcTOU5Bq5zPUJh9AzigWlBtc4HBDzageeqmy2t79vvnMTbNNJFLwESLX4+YJ
         vkCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709624; x=1799314424;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ot5GsO6oCJCOE40WyDwn+wxBkbkaol1EoRUWRAwZuo=;
        b=h2j94FLQ96teCsCsOfy4kPsjAsU1Uz5yMHdAbEalHkVPaSzY+aY85xga3Ld23zmg3v
         qguzb0cF0rFRPubUJLRW85QjGqtDKBULlJepTS16L9t+fk9BJyMDL4AhhZKnNzrm9oKk
         7jbwa35+zkt66mW7OY80xpjsbfKJQMkE3AR2KsPjtNFEYFv/BjstVm4gbOhsTZdj7GXd
         4yKsAQTGhqT1zawSy8r7vRshQjNNn7nN8+CZrO7u/oJX0VRx4fWqJzPnoKC0zKAyyeLS
         3zwxQ1hhUZnpJpTAN/xR3KKtygmYpZxYzvSdvR6lEVKeTn1rxUtb/iiPcmXVgXxL/dZ4
         4UJw==
X-Forwarded-Encrypted: i=1; AL+hErFWhiCox/z3H5dTtYjpMZ7yG999MRsUN7ujda3JjQ7yxVTAYxcSJfbAfBaG0gmDHTJr8z7x1z4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVbQo+IxVnrhuJEBsb5yG8jdCLEuBlRNMK2dTHyfvkll/DEhw8
	xE+gj9Wbx3ITZSXmEvse2fqQUFqTLntXn4uiw8NKR4Z1/D2D12uUeM2Rhy7XfMFYp38=
X-Gm-Gg: AZFdTZeh6NMdh7EpDhwJRxb92n2klGEaHCAGz0rbxAQLQTRGCudOZaUbA2C0Nmt+cYg
	t7U6CoPSlCIlURrgQMsdAYd49lWpSKr4ySJFk25fU4+ySoMdU+zEdZWz59RfH8PaZOTWmNvLRZg
	8G3rttm23P1mS56KiLDoESmzp2LhvSczDBTh3dZr9ttx3QM1F7zkLfmZ6FtwrtyLoVApCzgNonh
	J0/BN2wJHOzapu1hSLgVeEXPVzNNecTN4iGo5VLEzh6TfwrkjMFPukAPidkNm7hjtrWOdVRlT5B
	myRm+5W2J3UpjQ7D3evUhv/HcBeThrEQrh+/LL1yV5w9c3x1ymE7Ge2wD+xCovyOkaE6/fJL4cy
	D8fvrff7UB3voBsXpGWX2YUduZ1PZ92HZgkSlQZpIpDqZbmorW7lqt7gGg2W+yvMYJ94rftBwAS
	39DwQES069ymh207EIBhRq51KIwwxVPxnnzdf32ioYMA1g9dZW4PON6eb2ZQ0BE0uReewakyZNY
	13yc8ug/zCiatlRJ6caFIMXse3445rkWzGYFC2EJrsNpI2gb8OTNX6MXE4FuesQNow8qGGf22xX
	VAXVHyX7R15siB/m2fBQNzWOVVchkJMnQi2GTv2H
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr472643875e9.7.1798709623647;
        Thu, 31 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm870012065e9.15.2026.12.31.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:33:42 -0800 (PST)
Date: Thu, 31 Dec 2026 12:33:37 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Joshua Hay <joshua.a.hay@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Madhu Chittim <madhu.chittim@intel.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH net] idpf: fix NULL dereference in idpf_idc_vdev_mtu_event()
Message-ID: <azYhcfY6DUqgFQ3l@stanley.mountain>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The idpf_idc_vport_dev_down() function sets vdev_info->adev to NULL but
keeps vdev_info.  A later MTU change calls idpf_idc_vdev_mtu_event(),
which does device_lock(&vdev_info->adev->dev) before it checks adev
for NULL.  Check for NULL first and use the local adev pointer.

Fixes: ed6e1c8796a4 ("idpf: implement IDC vport aux driver MTU change handler")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/net/ethernet/intel/idpf/idpf_idc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_idc.c b/drivers/net/ethernet/intel/idpf/idpf_idc.c
index b6cd1c25ae5..bba595b994e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_idc.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_idc.c
@@ -160,11 +160,14 @@ void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 		/* RDMA is not enabled */
 		return;
 
+	adev = vdev_info->adev;
+	if (!adev)
+		return;
+
 	set_bit(event_type, event.type);
 
-	device_lock(&vdev_info->adev->dev);
-	adev = vdev_info->adev;
-	if (!adev || !adev->dev.driver)
+	device_lock(&adev->dev);
+	if (!adev->dev.driver)
 		goto unlock;
 	iadrv = container_of(adev->dev.driver,
 			     struct iidc_rdma_vport_auxiliary_drv,
@@ -172,7 +175,7 @@ void idpf_idc_vdev_mtu_event(struct iidc_rdma_vport_dev_info *vdev_info,
 	if (iadrv->event_handler)
 		iadrv->event_handler(vdev_info, &event);
 unlock:
-	device_unlock(&vdev_info->adev->dev);
+	device_unlock(&adev->dev);
 }
 
 /**
-- 
2.55.0

