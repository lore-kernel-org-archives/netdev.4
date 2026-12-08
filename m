Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746208;
	b=hBbxOCHs+rwv5Re4ZS0wZ4S00ffb/28KWbb5BL2gpvUAEO8bjQT+ikGpJ5pJn50pKlUT
	 5WqT6xWgq7ZwYBviIhui89zTHMrRuiHt64I9UQl5B/PyMk2Yl2DOJkjk05d8HfrBw7tjN
	 91Qso+LJ+/EXnVF6UQGE/vL6YAE0RtXUBBBuifU3v/O9UsoocEPwc1c9234oztrRqrh8v
	 AvbhCc8XyrAY2hdBn3zLaOljwUTTIj2iubS3cIjyLXHtBuzPzyGOd6KXOtXeRLO20MHdh
	 0CjTgOeMiHsJDRryeTZLG1gd6e81ve0fJpQahywfHL8b86jG1dfJ/nTyZqL7FUclegQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	b=JxK1ceJ9w2+u4DiLLP3H7j+2xGtxdmxGelSdn45o3b6xZuNicawXEuRw5JmphMO0dHTe
	 M4KPE2zx6Vt47ghuTT4uO6tr6ibpfcdD/U3eYCro3OVLhy3SGi95Au98LhQdbReF94Vyd
	 Rh4yn8VhzG2YuhuhQKQDEDQZ9oVCcjDvO/j557wTkKqurJIvRPCf95GS0IZe6zDTzSi4t
	 qw1lntBjUeLNCVVhkElk4BJNW7SElA4U4zrAzJrGgbuNe0YsmgZhOpH7kV/i9bsT+srxg
	 b2GlhG7Y2rSXjtom8+Oy5OwfC8h898Spl66gnR1aTpmsPcfbOW3t88HFbn+lq0ozUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+si7X+s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F69606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F+si7X+s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796746208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	b=F+si7X+sxugn0MDe3gRt8qPWhnGK5/VBifqqyc0qdcu5wIBDl0GZry20rcF25sO2//voIK
	2EtMPZXdl4lnUnNzygAECQybW0RHFkPtYxz1PXocagDaY+qRE5Y6DzZymbcTr3MBJCmY1q
	HUG5s8LAKkMKAiLRqabdsoGdpTdxD38=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-615-9_TaoonCN1ybLShdYRI4ig-1; Tue,
 8 Dec 2026 16:10:01 +0000
X-MC-Unique: 9_TaoonCN1ybLShdYRI4ig-1
X-Mimecast-MFC-AGG-ID: 9_TaoonCN1ybLShdYRI4ig_1796746200
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C23EF1920C39;
	Tue,  8 Dec 2026 16:09:56 +0000 (UTC)
Received: from jramaseu-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A50E130003AF;
	Tue,  8 Dec 2026 16:09:53 +0000 (UTC)
From: Jakub Ramaseuski <jramaseu@redhat.com>
To: intel-wired-lan@lists.osuosl.org
Cc: poros@redhat.com,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Jakub Ramaseuski <jramaseu@redhat.com>
Subject: [PATCH iwl-next v2 1/2] ice: release the profile ID on ice_add_prof() error paths
Date: Tue,  8 Dec 2026 17:05:54 +0100
Message-ID: <20261208160555.1348468-2-jramaseu@redhat.com>
In-Reply-To: <20261208160555.1348468-1-jramaseu@redhat.com>
References: <20261208160555.1348468-1-jramaseu@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

When no profile ID matches the extraction sequence, ice_add_prof()
allocates a new one. If ice_update_fd_swap() or ice_update_prof_masking()
then fails, it returns without freeing the ID, and if allocating the
profile map entry fails, without dropping the reference it took. Either
way the profile ID, a resource of the whole device, is leaked.

Free the ID on the first two paths, and drop the reference on the third
before jumping to err_ice_add_prof.

Fixes: 31ad4e4ee1e4 ("ice: Allocate flow profile")
Fixes: 148beb612031 ("ice: Initialize Flow Director resources")
Fixes: b199dddbd399 ("ice: Support non word aligned input set field")
Signed-off-by: Jakub Ramaseuski <jramaseu@redhat.com>
---
 drivers/net/ethernet/intel/ice/ice_flex_pipe.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
index 2a054d3abd466..b7d159b3da6da 100644
--- a/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
+++ b/drivers/net/ethernet/intel/ice/ice_flex_pipe.c
@@ -3065,14 +3065,20 @@ ice_add_prof(struct ice_hw *hw, enum ice_block blk, u64 id,
 			 * during Tx.
 			 */
 			status = ice_update_fd_swap(hw, prof_id, es);
-			if (status)
+			if (status) {
+				ice_write_es(hw, blk, prof_id, NULL, false);
+				ice_free_prof_id(hw, blk, prof_id);
 				goto err_ice_add_prof;
+			}
 		} else if (blk == ICE_BLK_FD) {
 			ice_disable_fd_swap(hw, prof_id);
 		}
 		status = ice_update_prof_masking(hw, blk, prof_id, masks);
-		if (status)
+		if (status) {
+			ice_write_es(hw, blk, prof_id, NULL, false);
+			ice_free_prof_id(hw, blk, prof_id);
 			goto err_ice_add_prof;
+		}
 
 		/* and write new es */
 		ice_write_es(hw, blk, prof_id, es, symm);
@@ -3083,6 +3089,7 @@ ice_add_prof(struct ice_hw *hw, enum ice_block blk, u64 id,
 	/* add profile info */
 	prof = devm_kzalloc_obj(ice_hw_to_dev(hw), *prof);
 	if (!prof) {
+		ice_prof_dec_ref(hw, blk, prof_id);
 		status = -ENOMEM;
 		goto err_ice_add_prof;
 	}
-- 
2.56.0

