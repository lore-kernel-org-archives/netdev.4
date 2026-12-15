Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315839;
	b=cajGerUo75EHxOwSPeBK4IQ1daB11LJZUTCgYuNrqjruitwh7ZJMWDJMkTJrt1ZQ+1UO
	 2+6WImNKeUJUAfJDktMVXIPnRs1bl3MhSBNmTBSF1iuZhKxOyVI/3h9BiN/9/KBtCbbQJ
	 //8dMvToJCgMH0uxWKkUHE6AqdFjMFmxKY4DF8ERQton3IRYvTFefaT0aWL2FH7MzJhai
	 +UHp1AscYpApSG2ZPV5T9cpekssd+i5ZNZFd0KTgBp6tjXPTffNJzGKRoeLn/nrivnvwV
	 /U04/8VL59x9Yr38sulL8eFJsFGkZFlloZmv7rG87cA6E2hu/gBc+Yk+0yHGQZR+vZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
	b=mF/+OlyEa1aRjz0KrGrUd9LtK/avw9H8ye30i+0gvavvVw+U9AgGIgvfboNUiOcjKXRK
	 PUP/CDKNIkI06haDrQnQB3MZp4WOLnyAUjQoy5/yiu4hUZUCn0vtIefCJnKftEzvY3hgE
	 +ezIsx5ZDgA6khf0ZnXgNYmAVR9c+HZaO155L2rkm/M0/ALZbJiDTglTEoS6K5rg4WKn8
	 jWZhkmnB66wXaPnI/GOtlUUpcUddm6XcVRM7sBcIfc/8OXlOVE0+ntIc/njXXvSxJ/NF5
	 Ij+MjCbHFJ1DwETRFRupGq+kmLSmtNjm+dUw2l7g+nLfGIYFYnJAm7rL+1PeYHa0EOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yw6unzAC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD1A606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD1A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yw6unzAC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GGpm2762996
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PLr6FWhm8qu84lPW5OzRrD
	LvwgEC36Lc2Fu4ptYQi8Q=; b=gVy1eEccGITXHx42fdRbGyKi4xPK4T//2MN3lG
	s3sQtL163FaZDx8AuiFVH5sYQRXErAsUKyl5ppCPcDbu9oqh9t429N4JljXljGYL
	Y3QxSwqPLrp1VlvWdKKiiW7RgoGMBK+kCG889IjewT0L27DJ7KP46TTG1a4IYjjd
	jamtdD9IKhfe/zaAIyO2I4elo3D34kNs/iAKKSi8IhMWTbQqsPVPZJY35DOjPGI7
	HSO6zyCn7JOQdaDfbaoZg0xlPvlrm9pnNmV97jlzbdmn8+1KN/CRe11YsO21tyM9
	iaYdTtmugW4CDlnK7suvJVOjxoxM1SCde+IGWChfnWMlDRlg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s9pd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4825e0729so523303b3a.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 22:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315837; x=1797920637; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=Yw6unzACQHaHlt4v/fkJ6Rfcl1XTxBFaDOzGyYxvqwfx0oqmQFMLch5/eInyYy1mHU
         27WvkRCHLOYXebLREukW8T87C2UrCNOzXnPDd22tRYXJ30eZbMv7PqSQyr1dQLekdF9l
         f3V/ORtQTQ8Tr/i1mumqE7CC7bBN+c52s/7ZWnEuDRYSPBGbgZc5QXoaqBgzYjB3wY0S
         6pby8EDJ7d1XCdrBxZpClPxSwnODs4m76DFyF7YfPbHBv0p0mnzHWIhJ5w0TRY52hZlC
         bx8bPGYEfSATCLaRjcFB+/1ck/bZ/tEBh11IyFYH0+LCIx3d9N3vAvagSQrC0zbzXnpS
         thog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315837; x=1797920637;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=sjQNRc+PQZyI68BhQwFijufU5AAQQkmAbqlSlWAgS5ra9ch/ej9vjqis/VmEW7LTxU
         nLeBT/K2fBkfcwa1WifVuMR2vOU05DODsDmQJHyR15J0QLyahqfW0sbbBxnUQZOoH96g
         j4N5Xk5V5g/ly4ZHY2hgEzYi9hU7d36XydF7CVxlKPeGREoUmbCRQ6SskF9dtuDRqxh2
         75QxfJJHw5TWAL+uNf7vR+t2zSVRXRu2RGWnjz1il0cV1mOEimoYl7o6y8ixqkpqgh+U
         xKBHKSsIbRkCcLBaUL66iil0L2hDF7FesTcSAsTJ5lJ4+IrXaCJ+V4naUwlgPZcNmZaf
         VgQA==
X-Forwarded-Encrypted: i=1; AL+hErFkXC7v7zhRvv8MhVnyif+ltTpu3hVwq0hjB8UBhYklFJZSijz2dcwmlmMoQJlfc77DJXubZKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoBNIwTRIta4HuyCZOk1rjekP2NbozyVgfWZMgjZKXgKz7XdCj
	61vYHKpfpowSDljIHOhtoKe2y2QzpcH2dZ9yjlVT7REKVzE8drbBiba3t8MbdctijR7XeEQYa7Z
	8YIC01oMqrjt0LmbIPIEqHoVAuNGMbEwhgWhRY9JTmWrihHgXvQiLx2K4eEM=
X-Gm-Gg: AZFdTZetq4KOYm5mMJhnCp1CL5lDIX9JjQD4/uS23s35QDjuzx/+NWQ5yRfN+OSMsiD
	BhQnZog3aQFSr7G7jyalTRfO3lI1rP5RLZxiHvtPf9TVrYWUJoKh5u1Rb5vd4hQB/bAsdLLfTLD
	/5dQYYakIVlDb52sCPvPEQIbHHoyYIYzyd42MTuQs5rMEd/1YzyMNKgLw9Fse3Iq5SHwk5OkyMl
	alAjJwPmU/DMlRQ/0vaXftrM4Ce/Oghx/R9yxDi0AQ/+eyIUOFM8k9xAWYq2yi9gdJ1ItWBSt9Q
	OJblICStF4nag+vVVKzZRCJCdkUJyDZI8M/dtgh9YtJGIhAbKUIttuJ7143VA2XjJ9UK8G3rcmX
	iO5cmRmfRbiLwGl0coK0Rx7g2gqbZ7wql+3SxMDNXoCs1uWwI6RX2CUBzmDV7uVB6TMqRhnnq2P
	x9W9I=
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261539a91.62.1797315836354;
        Mon, 14 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261530a91.62.1797315835817;
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Enable Ethernet on Talos (QCS615)
Date: Tue, 15 Dec 2026 11:53:36 +0530
Message-Id: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOjcIGsC/y2PTY7CMBSDr1JlTUb5J2HFPRCq0uSFZkELSagYo
 d59Hu0sLdn+7A+pUDJUcuo+pMCSa54nFPrQkTD66QY0R9REMKGZ5ZI+QzVc99BG6kA4JbRJjku
 CgUeBlN9b2eWKevAV6FD8FMZvBUb62Oq/s8DzhbS223dvmO/33E5dVNxFY4XQx4jMZMJw9MKCE
 oPUkUFMykcmLflSxlzbXH63BwvfyraxXHCKuH4fTBdJGU1eKWecZtH6M/JDnsIPUsl1Xdc/+kC
 eYAwBAAA=
X-Change-ID: 20250813-qcs615_eth-9e294256f913
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1901;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=qVscrbl4QZ+bGbUJT6Su4ooBmF06J3FXdn8oguR94YQ=;
 b=K2G6J/3JfJ00ZrMmKYPmnK4vlfoHL4r/ipiLKDCon2NvmEeY2jeYdvNslkX3kActPWB8n1osH
 EzsFNbiAIKeDgcarhHTeRO0mudfTQi0U3Y6nczmmM5p9mFOKax+e+0v
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX+pF87SU3jKsU
 R5XBRxekCWReUmMZ9wOC3YTpCIksfP1kvpsf4o3fgYxCaMKGw5kmJA2YUJqdA+D7BbHJXj5FlsT
 qoAT11NhfFzFw1rQb83b24A8oVPjJX0=
X-Proofpoint-GUID: CeuRUQG0qRK86RcfRzg3vFRVcnOctrAc
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20dcfd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xtxNgdcHervOl6XVkLYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: CeuRUQG0qRK86RcfRzg3vFRVcnOctrAc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX6waBswpXBlBt
 3NkFLAdncoWMD27bxpuW6FSPYJrbtqbcaCYvC7yqT/2usOn6zdEhxcPVITKw3Leb3u0HalEHW8b
 IvP9CVAEHCEl1xnxwhp3bW+gTWNUYU5P7u0l2iynnGYx7/yqlhc8bkt6xNBbl6jcx4sS59z4eAH
 TPt82x7IJMo+6wgGkbj29BugITQgiCHzZw8r1oART0x3Gbi0yRlf9TXxlLjS6U2pfu24qWNCwQQ
 pyP7kvJLc8vZQCJstt4Hi3UrtDq+24W9hE80N16wM/igSwSAy3WtFIH43zatfBVI9isg+UaOrod
 dxhfFpUbeySjKqm6saHR4MpZCn8yAPGiPRvzLB0hsz+t8urealLWoWy3zTZdVyMR3eHw5C+hMAe
 ithK5eMgJDKKIDOjziIB9tnDTliWtVdmw/HNWVs9Ts+qDDubRSS4QoaDbNCudTpWAeJpkf2pBx5
 Yn+L+3M1viHnsOo+5xQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

Hi,

This series revives and simplifies an old series to enable Ethernet on
Talos. Talos is capable of operating in proper RGMII-ID mode (with just
PHY-side delays). Therefore, the driver changes have been dropped and
only the DTS changes to enable it remain.

The bindings to document "qcs615-ethqos" are already present in the
Kernel tree.

An additional patch (patch 3) enables Ethernet on one more Talos
derivative board - the Talos EVK board (IQ-615 EVK). The first two
patches retain the original authorship.

Changes in v5:
 - Drop driver changes and just keep the DTS changes.
 - Changes made for sm6150.dtsi have been rebased to talos.dtsi, since
   the file was renamed after v4.
 - Moved the common pinctrl and MTL queue setup to talos.dtsi.
 - Tightened some commit messages, and formatting fixes (alphabetical
   ordering, property and property-names separated by a newline).
 - Use level-low PHY interrupt rather than edge-falling: Andrew.
 - Dropped Konrad's Reviewed-by tags since a lot of time has passed, and
   many things have changed.
 - Added an additional patch to enable ethernet on the Talos EVK board.
 - Link to v4: https://lore.kernel.org/all/20250819-qcs615_eth-v4-0-5050ed3402cb@oss.qualcomm.com/

---
Mohd Ayaan Anwar (1):
      arm64: dts: qcom: talos-evk: enable ethernet node

Yijie Yang (2):
      arm64: dts: qcom: talos: add ethernet controller
      arm64: dts: qcom: qcs615-ride: enable ethernet node

 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 +++++++++++++++++
 arch/arm64/boot/dts/qcom/talos-evk.dts   | 43 ++++++++++++++++
 arch/arm64/boot/dts/qcom/talos.dtsi      | 88 ++++++++++++++++++++++++++++++++
 3 files changed, 179 insertions(+)
---
base-commit: d419d682257d813f6cb7a28e42b35d0edf4ad038
change-id: 20250813-qcs615_eth-9e294256f913

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

