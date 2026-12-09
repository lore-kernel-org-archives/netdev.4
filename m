Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833749;
	b=qG1AwoRVbgcprR+IfBdsAmp9kmVMY4v66md7PFGiuIVylT8FB2716ZJteJ/1iNEwrZ9t
	 koFvw+ikP2AZ/QqpkLFMiVe/vtNahpNGB2BidVYgZy8ie0Tl4xIDjG3OSw2X7DK6PEkDJ
	 WBQfqQ1gr4sUHL3v0cHOUfc4zHMHnhmvZkjAr67WeyfMaA0tNBn3pXF58Dn7tjXSvVZLD
	 6xGZW8Tk76KajdIw/+OU/eV1BfX+OkpX2B2SDkk9B1g7thmWynMXVk/HWs9cXxigHOlHr
	 lYQyuHQy4Xvkx2afRAD9MQ2uFDi6m2wwZ917UORG0/JMmyht8fCx0swm++JQDBJL+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833749;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	b=UPX0ZQwQ5pg/ow6j7NdLe1+yjIrL/Mqyfjolcvr5WhK0WsphFzOEj5GGfm9Fl5vo2SbO
	 wNbaJpiX2xTwL136y/MQyFKveis/meUrphZLJ4I8B9ZoXqphtoHvtltIOvAwocQTtYoHb
	 yVNsacVy71mGDsqymxsSJXx9BpobSUaigf5uzPVi927rYfpx8twYLoJZAu12rP3NjcxUD
	 jld3ipeJVS8Ce6EpT3q0ndAHH+AmJ5ANtL93sQmMQO93wFpzsWYur8cIk8addw6Zak3yO
	 2d2Pny+y2CwkM1VaXdDsEwPhphGAhA1iBq6WO2U69MqXoq1GWW8XhvDye7mL4S4Npfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNwkU3dN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAB0606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAB0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNwkU3dN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796833748;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BHV3bNllSTq0qQzHsURULRofvwqsrs0ED0WQbJwEXsQ=;
	b=gNwkU3dNI6Sdj62y+TqwMGJjZRxQTHr39ULp6BAIO2GqwLrBpkwCZkpKSAJMDBSW2Vq5t7
	D62pGuVwLG0HrQ3uqQzJr3mg4Eb1HqrwpOkmZFxouJk5guUVuUL28Vf4+effYDey2e7TKs
	lHkI5VsCyW5TZ4YvPoLNIBOWDnpN+hw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-47-jPjJjJLsNreP8ShVZVIZ1Q-1; Wed,
 9 Dec 2026 16:29:00 +0000
X-MC-Unique: jPjJjJLsNreP8ShVZVIZ1Q-1
X-Mimecast-MFC-AGG-ID: jPjJjJLsNreP8ShVZVIZ1Q_1796833739
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1F22918A17DB;
	Wed,  9 Dec 2026 16:28:57 +0000 (UTC)
Received: from jramaseu-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1BCEC195606E;
	Wed,  9 Dec 2026 16:28:53 +0000 (UTC)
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
Subject: [PATCH iwl-next v3 1/2] ice: release the profile ID on ice_add_prof() error paths
Date: Wed,  9 Dec 2026 17:28:32 +0100
Message-ID: <20261209162833.2006828-2-jramaseu@redhat.com>
In-Reply-To: <20261209162833.2006828-1-jramaseu@redhat.com>
References: <20261209162833.2006828-1-jramaseu@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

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

